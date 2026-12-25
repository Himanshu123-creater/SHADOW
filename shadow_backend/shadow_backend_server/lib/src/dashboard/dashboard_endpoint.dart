import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Authenticated read-only aggregation endpoint for user-scoped scan telemetry
/// and PostgreSQL dashboard metrics (sanitized to exclude raw scan inputText).
class DashboardEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Returns exact PostgreSQL counts, risk distribution, latest benchmark run,
  /// and sanitized recent scan summaries for the authenticated user.
  Future<DashboardSummary> getDashboardSummary(Session session) async {
    final userId = session.authenticated?.userIdentifier;
    if (userId == null || userId.isEmpty) {
      throw ScamAnalysisException(
        code: 'UNAUTHORIZED',
        message: 'Authentication is required to view dashboard metrics.',
      );
    }

    final totalScans = await ScamScanRecord.db.count(
      session,
      where: (t) => t.userId.equals(userId),
    );
    final highRiskScans = await ScamScanRecord.db.count(
      session,
      where: (t) => t.userId.equals(userId) & t.riskLevel.equals('HIGH'),
    );
    final mediumRiskScans = await ScamScanRecord.db.count(
      session,
      where: (t) => t.userId.equals(userId) & t.riskLevel.equals('MEDIUM'),
    );
    final lowRiskScans = await ScamScanRecord.db.count(
      session,
      where: (t) => t.userId.equals(userId) & t.riskLevel.equals('LOW'),
    );
    final messageScans = await ScamScanRecord.db.count(
      session,
      where: (t) => t.userId.equals(userId) & t.scanType.equals('message'),
    );
    final linkScans = await ScamScanRecord.db.count(
      session,
      where: (t) => t.userId.equals(userId) & t.scanType.equals('link'),
    );

    final totalCommunityReports = await CommunityReport.db.count(session);
    final totalBenchmarkRuns = await BenchmarkRun.db.count(session);

    final latestRuns = await BenchmarkRun.db.find(
      session,
      orderBy: (t) => t.startedAt.desc(),
      limit: 1,
    );

    final rawRecentScans = await ScamScanRecord.db.find(
      session,
      where: (t) => t.userId.equals(userId),
      orderBy: (t) => t.createdAt.desc(),
      limit: 5,
    );

    final sanitizedRecentScans = rawRecentScans
        .map(
          (s) => RecentScanSummary(
            id: s.id,
            scanType: s.scanType,
            riskLevel: s.riskLevel,
            scamCategory: s.scamCategory,
            language: s.language,
            createdAt: s.createdAt,
          ),
        )
        .toList();

    final recentReports = await CommunityReport.db.find(
      session,
      orderBy: (t) => t.createdAt.desc(),
      limit: 5,
    );

    return DashboardSummary(
      totalScans: totalScans,
      highRiskScans: highRiskScans,
      mediumRiskScans: mediumRiskScans,
      lowRiskScans: lowRiskScans,
      messageScans: messageScans,
      linkScans: linkScans,
      totalCommunityReports: totalCommunityReports,
      totalBenchmarkRuns: totalBenchmarkRuns,
      latestBenchmarkRun: latestRuns.isEmpty ? null : latestRuns.first,
      recentScans: sanitizedRecentScans,
      recentReports: recentReports,
    );
  }
}
