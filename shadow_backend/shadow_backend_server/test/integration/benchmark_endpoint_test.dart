import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shadow_backend_server/src/generated/protocol.dart';
import 'package:shadow_backend_server/src/scam/gemini_scam_analyzer.dart';
import 'package:shadow_backend_server/src/testing/benchmark_endpoint.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

http.Response _geminiOkResponse(String risk, String category) {
  return http.Response(
    jsonEncode({
      'candidates': [
        {
          'content': {
            'parts': [
              {
                'text': jsonEncode({
                  'riskLevel': risk,
                  'scamCategory': category,
                  'indicators': ['Mocked indicator'],
                  'explanation': 'Mocked advisory explanation.',
                  'safetyActions': ['Verify independently.'],
                }),
              },
            ],
          },
        },
      ],
    }),
    200,
  );
}

BenchmarkTestCase _sampleCase(String code, String text, String expectedRisk) {
  return BenchmarkTestCase(
    caseCode: code,
    scanType: 'message',
    language: 'en',
    inputText: text,
    expectedRiskLevel: expectedRisk,
    expectedCategory: expectedRisk == 'LOW' ? 'Legitimate' : 'Phishing',
  );
}

void main() {
  withServerpod('Given BenchmarkEndpoint', (sessionBuilder, endpoints) {
    final authedAdmin = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        'bench-admin-1',
        {},
      ),
    );
    setUp(() {
      BenchmarkEndpoint.retryBaseDelayMs = 0;
    });

    tearDown(() {
      BenchmarkEndpoint.testAnalyzerOverride = null;
      BenchmarkEndpoint.retryBaseDelayMs = 1000;
    });

    test('retries transient HTTP 503 high-demand errors and succeeds', () async {
      int calls = 0;
      final mockClient = MockClient((request) async {
        calls++;
        if (calls <= 2) {
          return http.Response(
            jsonEncode({
              'error': {
                'message':
                    'This model is currently experiencing high demand. Please try again later.',
              },
            }),
            503,
          );
        }
        return _geminiOkResponse('HIGH', 'Phishing');
      });

      BenchmarkEndpoint.testAnalyzerOverride = GeminiScamAnalyzer(
        httpClient: mockClient,
        overrideApiKey: 'test-key',
      );

      final details = await endpoints.benchmark.startBenchmark(
        sessionBuilder,
        '503 Retry Test',
        [_sampleCase('C-503', 'Share OTP urgently', 'HIGH')],
        adminKey: null,
        delayMs: 0,
      );

      expect(calls, 3);
      expect(details.run.passedCases, 1);
      expect(details.run.errorCases, 0);
      expect(details.run.evaluatedCases, 1);
      expect(details.run.completionRate, 1.0);
    });

    test('retries transient HTTP 429 rate-limit errors and succeeds', () async {
      int calls = 0;
      final mockClient = MockClient((request) async {
        calls++;
        if (calls == 1) {
          return http.Response(
            jsonEncode({
              'error': {'message': 'Rate limit exceeded'},
            }),
            429,
          );
        }
        return _geminiOkResponse('LOW', 'Legitimate');
      });

      BenchmarkEndpoint.testAnalyzerOverride = GeminiScamAnalyzer(
        httpClient: mockClient,
        overrideApiKey: 'test-key',
      );

      final details = await endpoints.benchmark.startBenchmark(
        sessionBuilder,
        '429 Retry Test',
        [_sampleCase('C-429', 'See you at 5 PM', 'LOW')],
        adminKey: null,
        delayMs: 0,
      );

      expect(calls, 2);
      expect(details.run.passedCases, 1);
      expect(details.run.errorCases, 0);
    });

    test('does not retry permanent HTTP 400 errors', () async {
      int calls = 0;
      final mockClient = MockClient((request) async {
        calls++;
        return http.Response(
          jsonEncode({
            'error': {'message': 'Invalid request payload'},
          }),
          400,
        );
      });

      BenchmarkEndpoint.testAnalyzerOverride = GeminiScamAnalyzer(
        httpClient: mockClient,
        overrideApiKey: 'test-key',
      );

      final details = await endpoints.benchmark.startBenchmark(
        sessionBuilder,
        'Permanent 400 Test',
        [_sampleCase('C-400', 'Test input', 'HIGH')],
        adminKey: null,
        delayMs: 0,
      );

      expect(calls, 1);
      expect(details.run.errorCases, 1);
      expect(details.run.evaluatedCases, 0);
      expect(details.run.failedCases, 0);
      expect(details.run.completionRate, 0.0);
      expect(details.results.first.errorMessage, contains('HTTP 400'));
    });

    test('records error after exhausting max retries (4 attempts) without counting as misclassification',
        () async {
      int calls = 0;
      final mockClient = MockClient((request) async {
        calls++;
        return http.Response(
          jsonEncode({
            'error': {'message': 'Temporarily overloaded'},
          }),
          503,
        );
      });

      BenchmarkEndpoint.testAnalyzerOverride = GeminiScamAnalyzer(
        httpClient: mockClient,
        overrideApiKey: 'test-key',
      );

      final details = await endpoints.benchmark.startBenchmark(
        sessionBuilder,
        'Exhausted Retries Test',
        [_sampleCase('C-EXH', 'Test input', 'HIGH')],
        adminKey: null,
        delayMs: 0,
      );

      expect(calls, 4); // 1 initial + 3 retries
      expect(details.run.errorCases, 1);
      expect(details.run.evaluatedCases, 0);
      expect(details.run.failedCases, 0);
      expect(details.run.accuracy, 0.0);
      expect(details.run.completionRate, 0.0);
      expect(details.results.first.errorMessage, contains('HTTP 503'));
    });

    test('separates classification accuracy from API errors and never modifies scam_scan_record',
        () async {
      final mockClient = MockClient((request) async {
        final body = jsonDecode(request.body) as Map<String, dynamic>;
        final userText =
            ((body['contents'] as List).first['parts'] as List).first['text']
                as String;

        if (userText.contains('trigger-503')) {
          return http.Response(
            jsonEncode({
              'error': {'message': 'High demand'},
            }),
            503,
          );
        }
        if (userText.contains('OTP') || userText.contains('false-positive')) {
          return _geminiOkResponse('HIGH', 'Phishing');
        }
        return _geminiOkResponse('LOW', 'Legitimate');
      });

      BenchmarkEndpoint.testAnalyzerOverride = GeminiScamAnalyzer(
        httpClient: mockClient,
        overrideApiKey: 'test-key',
      );

      final beforeScans = await endpoints.scam.getScanHistory(
        authedAdmin,
        limit: 50,
      );

      final details = await endpoints.benchmark.startBenchmark(
        sessionBuilder,
        'Metrics Separation Test',
        [
          _sampleCase('M-01', 'Share OTP now', 'HIGH'), // PASS (TP)
          _sampleCase('M-02', 'Lunch at noon', 'LOW'), // PASS (TN)
          _sampleCase('M-03', 'false-positive text', 'LOW'), // FAIL (FP)
          _sampleCase('M-04', 'trigger-503 error', 'HIGH'), // ERROR
        ],
        adminKey: null,
        delayMs: 0,
      );

      // 4 total, 3 evaluated (75% completion), 2 correct, 1 incorrect, 1 API error
      // Classification accuracy = 2 / 3 (66.67%), NOT 2 / 4!
      expect(details.run.totalCases, 4);
      expect(details.run.evaluatedCases, 3);
      expect(details.run.passedCases, 2);
      expect(details.run.failedCases, 1);
      expect(details.run.errorCases, 1);
      expect(details.run.falsePositives, 1);
      expect(details.run.falseNegatives, 0);
      expect(details.run.completionRate, closeTo(0.75, 0.001));
      expect(details.run.accuracy, closeTo(2 / 3, 0.001));
      expect(details.run.precision, closeTo(0.5, 0.001));
      expect(details.run.recall, closeTo(1.0, 0.001));

      final afterScans = await endpoints.scam.getScanHistory(
        authedAdmin,
        limit: 50,
      );
      expect(afterScans.length, beforeScans.length);
    });
  });
}
