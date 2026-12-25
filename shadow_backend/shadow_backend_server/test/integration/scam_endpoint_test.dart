import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shadow_backend_server/src/generated/protocol.dart';
import 'package:shadow_backend_server/src/scam/gemini_scam_analyzer.dart';
import 'package:shadow_backend_server/src/scam/scam_endpoint.dart';
import 'package:shadow_backend_server/src/security/rate_limiter.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

MockClient _okMockClient() {
  return MockClient((request) async {
    final geminiBody = {
      'candidates': [
        {
          'content': {
            'parts': [
              {
                'text': jsonEncode({
                  'riskLevel': 'HIGH',
                  'scamCategory': 'Banking / KYC Phishing',
                  'indicators': [
                    'Urgent account suspension threat',
                    'Requests OTP via external link',
                  ],
                  'explanation':
                      'This message exhibits strong indicators of a KYC phishing attempt. Treat this as advisory and verify directly with your bank.',
                  'safetyActions': [
                    'Do not click the link or share your OTP.',
                  ],
                }),
              },
            ],
          },
        },
      ],
    };
    return http.Response(jsonEncode(geminiBody), 200);
  });
}

void main() {
  withServerpod('Given ScamEndpoint', (sessionBuilder, endpoints) {
    final userA = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        'user-a-uuid',
        {},
      ),
    );
    final userB = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        'user-b-uuid',
        {},
      ),
    );

    setUp(() {
      ScamEndpoint.rateLimiter = SlidingWindowRateLimiter(
        maxRequests: 15,
        window: const Duration(minutes: 1),
      );
    });

    tearDown(() {
      ScamEndpoint.testAnalyzerOverride = null;
    });

    test('blocks unauthenticated calls to analyzeScam, getScanHistory, and clearScanHistory',
        () async {
      await expectLater(
        () => endpoints.scam.analyzeScam(
          sessionBuilder,
          'Test message',
          scanType: 'message',
          language: 'en',
        ),
        throwsA(isA<ServerpodUnauthenticatedException>()),
      );

      await expectLater(
        () => endpoints.scam.getScanHistory(sessionBuilder, limit: 50),
        throwsA(isA<ServerpodUnauthenticatedException>()),
      );

      await expectLater(
        () => endpoints.scam.clearScanHistory(sessionBuilder),
        throwsA(isA<ServerpodUnauthenticatedException>()),
      );
    });

    test('rejects empty input with INVALID_INPUT', () async {
      await expectLater(
        () => endpoints.scam.analyzeScam(
          userA,
          '   ',
          scanType: 'message',
          language: 'en',
        ),
        throwsA(
          isA<ScamAnalysisException>()
              .having((e) => e.code, 'code', 'INVALID_INPUT'),
        ),
      );
    });

    test('throws API_KEY_MISSING when no Gemini API key is configured', () async {
      ScamEndpoint.testAnalyzerOverride = GeminiScamAnalyzer(overrideApiKey: '');
      await expectLater(
        () => endpoints.scam.analyzeScam(
          userA,
          'Share your OTP urgently',
          scanType: 'message',
          language: 'en',
        ),
        throwsA(
          isA<ScamAnalysisException>()
              .having((e) => e.code, 'code', 'API_KEY_MISSING'),
        ),
      );
    });

    test('isolates scan history per user and prevents cross-user deletion',
        () async {
      ScamEndpoint.testAnalyzerOverride = GeminiScamAnalyzer(
        httpClient: _okMockClient(),
        overrideApiKey: 'test-secret-key',
      );

      final savedA = await endpoints.scam.analyzeScam(
        userA,
        'User A private OTP message',
        scanType: 'message',
        language: 'en',
      );
      expect(savedA.userId, 'user-a-uuid');

      // User B should not see User A's scan
      final historyB = await endpoints.scam.getScanHistory(userB, limit: 50);
      expect(historyB, isEmpty);

      // User B clearing history must NOT delete User A's scan
      final deletedByB = await endpoints.scam.clearScanHistory(userB);
      expect(deletedByB, 0);

      final historyA = await endpoints.scam.getScanHistory(userA, limit: 50);
      expect(historyA.length, 1);
      expect(historyA.first.id, savedA.id);

      // User A can clear their own history
      final deletedByA = await endpoints.scam.clearScanHistory(userA);
      expect(deletedByA, 1);
    });

    test('enforces per-user rate limiting with RATE_LIMIT_EXCEEDED', () async {
      ScamEndpoint.rateLimiter = SlidingWindowRateLimiter(
        maxRequests: 2,
        window: const Duration(minutes: 1),
      );
      ScamEndpoint.testAnalyzerOverride = GeminiScamAnalyzer(
        httpClient: _okMockClient(),
        overrideApiKey: 'test-secret-key',
      );

      await endpoints.scam.analyzeScam(
        userA,
        'First scan',
        scanType: 'message',
        language: 'en',
      );
      await endpoints.scam.analyzeScam(
        userA,
        'Second scan',
        scanType: 'message',
        language: 'en',
      );

      await expectLater(
        () => endpoints.scam.analyzeScam(
          userA,
          'Third scan exceeds limit',
          scanType: 'message',
          language: 'en',
        ),
        throwsA(
          isA<ScamAnalysisException>()
              .having((e) => e.code, 'code', 'RATE_LIMIT_EXCEEDED'),
        ),
      );
    });
  });
}
