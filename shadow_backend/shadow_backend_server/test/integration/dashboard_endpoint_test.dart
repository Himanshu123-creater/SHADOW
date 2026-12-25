import 'package:shadow_backend_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given DashboardEndpoint', (sessionBuilder, endpoints) {
    final userA = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        'dash-user-a',
        {},
      ),
    );
    final userB = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        'dash-user-b',
        {},
      ),
    );

    test('blocks unauthenticated calls to getDashboardSummary', () async {
      await expectLater(
        () => endpoints.dashboard.getDashboardSummary(sessionBuilder),
        throwsA(isA<ServerpodUnauthenticatedException>()),
      );
    });

    test('returns user-scoped counts and sanitized RecentScanSummary without inputText',
        () async {
      final session = sessionBuilder.build();
      try {
        final now = DateTime.now().toUtc();

        await ScamScanRecord.db.insertRow(
          session,
          ScamScanRecord(
            userId: 'dash-user-a',
            scanType: 'message',
            inputText: 'SENSITIVE USER A OTP MESSAGE',
            language: 'en',
            riskLevel: 'HIGH',
            scamCategory: 'Banking / KYC',
            indicators: const ['OTP request'],
            explanation: 'Advisory explanation.',
            safetyActions: const ['Do not share OTP.'],
            modelUsed: 'gemini-3.5-flash-lite',
            createdAt: now.subtract(const Duration(minutes: 5)),
          ),
        );

        await ScamScanRecord.db.insertRow(
          session,
          ScamScanRecord(
            userId: 'dash-user-b',
            scanType: 'link',
            inputText: 'SENSITIVE USER B URL',
            language: 'en',
            riskLevel: 'LOW',
            scamCategory: 'Legitimate',
            indicators: const [],
            explanation: 'No strong indicators.',
            safetyActions: const ['Verify sender.'],
            modelUsed: 'gemini-3.5-flash-lite',
            createdAt: now.subtract(const Duration(minutes: 1)),
          ),
        );

        await CommunityReport.db.insertRow(
          session,
          CommunityReport(
            reportTitle: 'Fake UPI Refund Call',
            scamType: 'UPI / Payment',
            description: 'Caller asked for UPI PIN.',
            suspiciousContent: null,
            platform: 'Phone Call',
            language: 'en',
            riskLevel: 'HIGH',
            status: 'REPORTED',
            createdAt: now,
          ),
        );
      } finally {
        await session.close();
      }

      final summaryA = await endpoints.dashboard.getDashboardSummary(userA);
      expect(summaryA.totalScans, 1);
      expect(summaryA.highRiskScans, 1);
      expect(summaryA.lowRiskScans, 0);
      expect(summaryA.recentScans.length, 1);
      expect(summaryA.recentScans.first, isA<RecentScanSummary>());
      expect(summaryA.recentScans.first.scamCategory, 'Banking / KYC');

      // Verify serialized JSON does NOT contain raw inputText
      final jsonStr = summaryA.toJson().toString();
      expect(jsonStr.contains('SENSITIVE USER A OTP MESSAGE'), isFalse);

      // User B only sees User B's scan
      final summaryB = await endpoints.dashboard.getDashboardSummary(userB);
      expect(summaryB.totalScans, 1);
      expect(summaryB.lowRiskScans, 1);
      expect(summaryB.highRiskScans, 0);
    });
  });
}
