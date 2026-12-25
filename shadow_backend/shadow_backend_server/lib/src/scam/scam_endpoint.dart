import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../security/rate_limiter.dart';
import 'gemini_scam_analyzer.dart';

/// Serverpod endpoint for authenticated AI-powered scam analysis and
/// user-scoped PostgreSQL scan history.
class ScamEndpoint extends Endpoint {
  /// Optional injectable analyzer for deterministic testing.
  static GeminiScamAnalyzer? testAnalyzerOverride;

  /// Per-user sliding-window rate limiter for Gemini scam analysis.
  static SlidingWindowRateLimiter rateLimiter = SlidingWindowRateLimiter(
    maxRequests: 15,
    window: const Duration(minutes: 1),
  );

  @override
  bool get requireLogin => true;

  String _requireUserId(Session session) {
    final userId = session.authenticated?.userIdentifier;
    if (userId == null || userId.isEmpty) {
      throw ScamAnalysisException(
        code: 'UNAUTHORIZED',
        message: 'Authentication is required to access scan features.',
      );
    }
    return userId;
  }

  /// Analyzes a suspicious message or URL using Gemini AI on the server,
  /// saves the structured result scoped to the authenticated user, and returns it.
  Future<ScamScanRecord> analyzeScam(
    Session session,
    String inputText, {
    String scanType = 'message',
    String language = 'en',
  }) async {
    final userId = _requireUserId(session);

    if (!rateLimiter.allow(userId)) {
      throw ScamAnalysisException(
        code: 'RATE_LIMIT_EXCEEDED',
        message:
            'Too many scan requests. Please wait a minute before analyzing again.',
      );
    }

    final trimmed = inputText.trim();
    if (trimmed.isEmpty) {
      throw ScamAnalysisException(
        code: 'INVALID_INPUT',
        message: 'Please provide a message or URL to analyze.',
      );
    }
    if (trimmed.length > 4000) {
      throw ScamAnalysisException(
        code: 'INPUT_TOO_LONG',
        message: 'Input exceeds the 4,000-character limit.',
      );
    }

    final normalizedType =
        scanType.trim().toLowerCase() == 'link' ? 'link' : 'message';
    final normalizedLang = language.trim().toLowerCase() == 'hi' ? 'hi' : 'en';

    final analyzer = testAnalyzerOverride ?? GeminiScamAnalyzer();
    final analysis = await analyzer.analyze(
      session: session,
      inputText: trimmed,
      scanType: normalizedType,
      language: normalizedLang,
    );

    final record = ScamScanRecord(
      userId: userId,
      scanType: normalizedType,
      inputText: trimmed,
      language: normalizedLang,
      riskLevel: analysis.riskLevel,
      scamCategory: analysis.scamCategory,
      indicators: analysis.indicators,
      explanation: analysis.explanation,
      safetyActions: analysis.safetyActions,
      modelUsed: analysis.modelUsed,
      createdAt: DateTime.now().toUtc(),
    );

    return await ScamScanRecord.db.insertRow(session, record);
  }

  /// Retrieves recent scam scan records for the authenticated user only.
  Future<List<ScamScanRecord>> getScanHistory(
    Session session, {
    int limit = 50,
  }) async {
    final userId = _requireUserId(session);
    final safeLimit = limit.clamp(1, 200);
    return await ScamScanRecord.db.find(
      session,
      where: (t) => t.userId.equals(userId),
      orderBy: (t) => t.createdAt.desc(),
      limit: safeLimit,
    );
  }

  /// Deletes only the authenticated user's scan history records from PostgreSQL.
  Future<int> clearScanHistory(Session session) async {
    final userId = _requireUserId(session);
    final deleted = await ScamScanRecord.db.deleteWhere(
      session,
      where: (t) => t.userId.equals(userId),
    );
    return deleted.length;
  }
}
