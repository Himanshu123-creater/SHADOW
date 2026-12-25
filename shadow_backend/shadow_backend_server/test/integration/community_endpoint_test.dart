import 'package:shadow_backend_server/src/community/community_endpoint.dart';
import 'package:shadow_backend_server/src/generated/protocol.dart';
import 'package:shadow_backend_server/src/security/rate_limiter.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given CommunityEndpoint', (sessionBuilder, endpoints) {
    final authedUser = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        'community-user-1',
        {},
      ),
    );

    setUp(() {
      CommunityEndpoint.submitRateLimiter = SlidingWindowRateLimiter(
        maxRequests: 5,
        window: const Duration(minutes: 5),
      );
    });

    test('blocks unauthenticated submitReport with UNAUTHORIZED', () async {
      await expectLater(
        () => endpoints.community.submitReport(
          sessionBuilder,
          reportTitle: 'Fake UPI Alert',
          scamType: 'UPI / Payment',
          description: 'Asked for PIN.',
          suspiciousContent: null,
          platform: 'WhatsApp',
          language: 'en',
          riskLevel: 'HIGH',
        ),
        throwsA(
          isA<ScamAnalysisException>()
              .having((e) => e.code, 'code', 'UNAUTHORIZED'),
        ),
      );
    });

    test('rejects empty title or description with INVALID_INPUT', () async {
      await expectLater(
        () => endpoints.community.submitReport(
          authedUser,
          reportTitle: '   ',
          scamType: 'UPI / Payment',
          description: 'Valid description',
          suspiciousContent: null,
          platform: 'WhatsApp',
          language: 'en',
          riskLevel: 'HIGH',
        ),
        throwsA(
          isA<ScamAnalysisException>()
              .having((e) => e.code, 'code', 'INVALID_INPUT'),
        ),
      );
    });

    test('persists REPORTED submissions, returns only APPROVED in getReports, and computes stats',
        () async {
      final r1 = await endpoints.community.submitReport(
        authedUser,
        reportTitle: 'Fake UPI Collect Request',
        scamType: 'UPI / Payment',
        description: 'Asked to enter UPI PIN to receive cashback.',
        suspiciousContent: 'Approve Rs 5000 collect request',
        platform: 'WhatsApp',
        language: 'en',
        riskLevel: 'HIGH',
      );

      final r2 = await endpoints.community.submitReport(
        authedUser,
        reportTitle: 'Suspicious Shortened Link',
        scamType: 'Phishing Link',
        description: 'Received bit.ly link claiming bank KYC update.',
        suspiciousContent: 'https://bit.ly/demo-kyc',
        platform: 'SMS',
        language: 'hi',
        riskLevel: 'MEDIUM',
      );

      expect(r1.id, isNotNull);
      expect(r1.status, 'REPORTED');
      expect(r2.status, 'REPORTED');

      // Newly submitted REPORTED items must NOT appear in public getReports()
      final unapprovedList = await endpoints.community.getReports(
        sessionBuilder,
        scamType: null,
        limit: 50,
      );
      expect(unapprovedList.any((r) => r.id == r1.id), isFalse);
      expect(unapprovedList.any((r) => r.id == r2.id), isFalse);

      // Approve r1 directly in DB to simulate moderation
      final session = sessionBuilder.build();
      try {
        await CommunityReport.db.updateRow(
          session,
          r1.copyWith(status: 'APPROVED'),
        );
      } finally {
        await session.close();
      }

      final approvedAll = await endpoints.community.getReports(
        sessionBuilder,
        scamType: null,
        limit: 50,
      );
      expect(approvedAll.any((r) => r.id == r1.id), isTrue);
      expect(approvedAll.any((r) => r.id == r2.id), isFalse);

      final upiOnly = await endpoints.community.getReports(
        sessionBuilder,
        scamType: 'UPI / Payment',
        limit: 50,
      );
      expect(upiOnly.any((r) => r.id == r1.id), isTrue);

      final fetched = await endpoints.community.getReportById(
        sessionBuilder,
        r1.id!,
      );
      expect(fetched.reportTitle, 'Fake UPI Collect Request');

      final stats = await endpoints.community.getCommunityStatistics(
        sessionBuilder,
      );
      expect(stats.totalReports, greaterThanOrEqualTo(2));
    });

    test('enforces rate limiting on submitReport', () async {
      CommunityEndpoint.submitRateLimiter = SlidingWindowRateLimiter(
        maxRequests: 1,
        window: const Duration(minutes: 5),
      );

      await endpoints.community.submitReport(
        authedUser,
        reportTitle: 'First report',
        scamType: 'UPI / Payment',
        description: 'First valid description',
        suspiciousContent: null,
        platform: 'SMS',
        language: 'en',
        riskLevel: 'HIGH',
      );

      await expectLater(
        () => endpoints.community.submitReport(
          authedUser,
          reportTitle: 'Second report',
          scamType: 'UPI / Payment',
          description: 'Second valid description',
          suspiciousContent: null,
          platform: 'SMS',
          language: 'en',
          riskLevel: 'HIGH',
        ),
        throwsA(
          isA<ScamAnalysisException>()
              .having((e) => e.code, 'code', 'RATE_LIMIT_EXCEEDED'),
        ),
      );
    });
  });
}
