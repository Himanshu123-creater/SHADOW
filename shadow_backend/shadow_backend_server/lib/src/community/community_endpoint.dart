import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../security/rate_limiter.dart';

/// Serverpod endpoint for persistent PostgreSQL Community Intelligence reports.
class CommunityEndpoint extends Endpoint {
  /// Per-user sliding-window rate limiter for community report submissions.
  static SlidingWindowRateLimiter submitRateLimiter = SlidingWindowRateLimiter(
    maxRequests: 5,
    window: const Duration(minutes: 5),
  );

  /// Validates and persists a new community scam report in PostgreSQL.
  /// Requires an authenticated user session and enforces rate limiting.
  Future<CommunityReport> submitReport(
    Session session, {
    required String reportTitle,
    required String scamType,
    required String description,
    String? suspiciousContent,
    required String platform,
    String language = 'en',
    String riskLevel = 'HIGH',
  }) async {
    final userId = session.authenticated?.userIdentifier;
    if (userId == null || userId.isEmpty) {
      throw ScamAnalysisException(
        code: 'UNAUTHORIZED',
        message: 'Authentication is required to submit community reports.',
      );
    }

    if (!submitRateLimiter.allow(userId)) {
      throw ScamAnalysisException(
        code: 'RATE_LIMIT_EXCEEDED',
        message:
            'Too many community reports submitted. Please wait before submitting again.',
      );
    }

    final title = reportTitle.trim();
    final type = scamType.trim();
    final desc = description.trim();
    final plat = platform.trim();
    final content = suspiciousContent?.trim();

    if (title.isEmpty || title.length > 160) {
      throw ScamAnalysisException(
        code: 'INVALID_INPUT',
        message: 'Report title must be between 1 and 160 characters.',
      );
    }
    if (type.isEmpty || type.length > 80) {
      throw ScamAnalysisException(
        code: 'INVALID_INPUT',
        message: 'Please select a valid scam category.',
      );
    }
    if (desc.isEmpty || desc.length > 2000) {
      throw ScamAnalysisException(
        code: 'INVALID_INPUT',
        message: 'Description must be between 1 and 2,000 characters.',
      );
    }
    if (content != null && content.length > 2000) {
      throw ScamAnalysisException(
        code: 'INVALID_INPUT',
        message: 'Suspicious content cannot exceed 2,000 characters.',
      );
    }
    if (plat.isEmpty || plat.length > 60) {
      throw ScamAnalysisException(
        code: 'INVALID_INPUT',
        message: 'Please select a valid platform/channel.',
      );
    }

    final normalizedLang = language.trim().toLowerCase() == 'hi' ? 'hi' : 'en';
    final normalizedRisk = _normalizeRisk(riskLevel);

    final report = CommunityReport(
      reportTitle: title,
      scamType: type,
      description: desc,
      suspiciousContent:
          (content != null && content.isNotEmpty) ? content : null,
      platform: plat,
      language: normalizedLang,
      riskLevel: normalizedRisk,
      status: 'REPORTED',
      createdAt: DateTime.now().toUtc(),
    );

    return await CommunityReport.db.insertRow(session, report);
  }

  /// Retrieves APPROVED community scam reports from PostgreSQL, newest first.
  /// Newly submitted (`REPORTED`) reports are excluded until approved.
  Future<List<CommunityReport>> getReports(
    Session session, {
    String? scamType,
    int limit = 50,
  }) async {
    final safeLimit = limit.clamp(1, 200);
    final filterType = scamType?.trim();

    if (filterType != null &&
        filterType.isNotEmpty &&
        filterType.toLowerCase() != 'all') {
      return await CommunityReport.db.find(
        session,
        where: (t) =>
            t.status.equals('APPROVED') & t.scamType.equals(filterType),
        orderBy: (t) => t.createdAt.desc(),
        limit: safeLimit,
      );
    }

    return await CommunityReport.db.find(
      session,
      where: (t) => t.status.equals('APPROVED'),
      orderBy: (t) => t.createdAt.desc(),
      limit: safeLimit,
    );
  }

  /// Retrieves a single community report by its PostgreSQL ID.
  Future<CommunityReport> getReportById(Session session, int id) async {
    final report = await CommunityReport.db.findById(session, id);
    if (report == null) {
      throw ScamAnalysisException(
        code: 'NOT_FOUND',
        message: 'Community report $id was not found.',
      );
    }
    return report;
  }

  /// Computes aggregate community report statistics directly from PostgreSQL.
  Future<CommunityStatistics> getCommunityStatistics(Session session) async {
    final all = await CommunityReport.db.find(session);

    int high = 0;
    int medium = 0;
    int low = 0;
    final categoryCounts = <String, int>{};

    for (final r in all) {
      switch (r.riskLevel.toUpperCase()) {
        case 'HIGH':
          high++;
        case 'MEDIUM':
          medium++;
        case 'LOW':
          low++;
      }
      categoryCounts[r.scamType] = (categoryCounts[r.scamType] ?? 0) + 1;
    }

    String topCategory = 'None';
    int topCount = 0;
    categoryCounts.forEach((cat, count) {
      if (count > topCount) {
        topCount = count;
        topCategory = cat;
      }
    });

    return CommunityStatistics(
      totalReports: all.length,
      highRiskReports: high,
      mediumRiskReports: medium,
      lowRiskReports: low,
      topCategory: topCategory,
      categoryCounts: categoryCounts,
    );
  }

  String _normalizeRisk(String raw) {
    final upper = raw.trim().toUpperCase();
    if (upper == 'HIGH' || upper == 'MEDIUM' || upper == 'LOW') {
      return upper;
    }
    return 'HIGH';
  }
}
