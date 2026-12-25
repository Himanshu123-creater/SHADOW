import 'dart:io';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../scam/gemini_scam_analyzer.dart';

/// Isolated Testing Lab endpoint for evaluating Gemini scam detection
/// against labeled test cases without modifying `scam_scan_record`.
class BenchmarkEndpoint extends Endpoint {
  /// Optional injectable analyzer for deterministic backend testing.
  static GeminiScamAnalyzer? testAnalyzerOverride;

  /// Base delay in milliseconds for exponential backoff (1s, 2s, 4s).
  /// Can be overridden in tests to avoid multi-second waits.
  static int retryBaseDelayMs = 1000;

  void _authorize(Session session, String? adminKey) {
    final configuredKey = session.passwords['testingLabKey']?.trim() ??
        Platform.environment['SHADOW_TESTING_LAB_KEY']?.trim();
    final runMode = session.serverpod.runMode;
    final isDevOrTest = runMode == 'development' || runMode == 'test';

    if (configuredKey != null && configuredKey.isNotEmpty) {
      if (adminKey?.trim() != configuredKey) {
        throw ScamAnalysisException(
          code: 'UNAUTHORIZED',
          message: 'Invalid or missing Testing Lab admin key.',
        );
      }
      return;
    }

    if (!isDevOrTest) {
      throw ScamAnalysisException(
        code: 'UNAUTHORIZED',
        message:
            'Testing Lab is disabled in $runMode unless testingLabKey is configured.',
      );
    }
  }

  /// Executes a labeled benchmark suite sequentially with rate-limit pacing
  /// and exponential-backoff retry handling, storing results exclusively in
  /// `benchmark_run` and `benchmark_case_result`.
  Future<BenchmarkRunDetails> startBenchmark(
    Session session,
    String name,
    List<BenchmarkTestCase> cases, {
    String? adminKey,
    int delayMs = 200,
  }) async {
    _authorize(session, adminKey);

    final trimmedName = name.trim();
    if (trimmedName.isEmpty) {
      throw ScamAnalysisException(
        code: 'INVALID_INPUT',
        message: 'Benchmark run name cannot be empty.',
      );
    }
    if (cases.isEmpty) {
      throw ScamAnalysisException(
        code: 'INVALID_INPUT',
        message: 'Provide at least one labeled test case.',
      );
    }
    if (cases.length > 500) {
      throw ScamAnalysisException(
        code: 'INVALID_INPUT',
        message: 'Maximum 500 cases per benchmark run.',
      );
    }

    final safeDelayMs = delayMs.clamp(0, 5000);
    final analyzer = testAnalyzerOverride ?? GeminiScamAnalyzer();
    final startedAt = DateTime.now().toUtc();

    var run = await BenchmarkRun.db.insertRow(
      session,
      BenchmarkRun(
        name: trimmedName,
        modelUsed: GeminiScamAnalyzer.defaultModel,
        status: 'RUNNING',
        totalCases: cases.length,
        evaluatedCases: 0,
        passedCases: 0,
        failedCases: 0,
        errorCases: 0,
        accuracy: 0.0,
        completionRate: 0.0,
        precision: 0.0,
        recall: 0.0,
        f1Score: 0.0,
        falsePositives: 0,
        falseNegatives: 0,
        startedAt: startedAt,
      ),
    );

    final runId = run.id!;
    final savedResults = <BenchmarkCaseResult>[];

    int evaluatedCount = 0;
    int passedCount = 0;
    int incorrectCount = 0;
    int errorCount = 0;
    int truePositives = 0;
    int falsePositives = 0;
    int falseNegatives = 0;

    for (int i = 0; i < cases.length; i++) {
      final tc = cases[i];
      if (i > 0 && safeDelayMs > 0) {
        await Future<void>.delayed(Duration(milliseconds: safeDelayMs));
      }

      final expectedRisk = _normalizeRisk(tc.expectedRiskLevel);
      final expectedPositive = _isPositiveThreat(expectedRisk);
      final scanType =
          tc.scanType.trim().toLowerCase() == 'link' ? 'link' : 'message';
      final language =
          tc.language.trim().toLowerCase() == 'hi' ? 'hi' : 'en';

      final sw = Stopwatch()..start();
      String? actualRisk;
      String? actualCategory;
      String? errorMessage;
      bool passed = false;

      if (tc.inputText.trim().isEmpty) {
        sw.stop();
        errorCount++;
        errorMessage = 'INVALID_INPUT: Test case inputText is empty.';
      } else {
        try {
          final output = await _analyzeWithRetry(
            analyzer: analyzer,
            session: session,
            inputText: tc.inputText,
            scanType: scanType,
            language: language,
          );
          sw.stop();
          evaluatedCount++;
          actualRisk = _normalizeRisk(output.riskLevel);
          actualCategory = output.scamCategory;
          passed = actualRisk == expectedRisk;

          if (passed) {
            passedCount++;
          } else {
            // Only count evaluated misclassifications as incorrect predictions.
            incorrectCount++;
          }

          final actualPositive = _isPositiveThreat(actualRisk);
          if (expectedPositive && actualPositive) {
            truePositives++;
          } else if (!expectedPositive && actualPositive) {
            falsePositives++;
          } else if (expectedPositive && !actualPositive) {
            falseNegatives++;
          }
        } catch (e) {
          sw.stop();
          // API errors are tracked separately and never counted as incorrect classifications.
          errorCount++;
          errorMessage = e.toString();
        }
      }

      final caseRow = await BenchmarkCaseResult.db.insertRow(
        session,
        BenchmarkCaseResult(
          runId: runId,
          caseCode: tc.caseCode.trim(),
          scanType: scanType,
          language: language,
          inputText: tc.inputText,
          expectedRiskLevel: expectedRisk,
          actualRiskLevel: actualRisk,
          expectedCategory: tc.expectedCategory.trim(),
          actualCategory: actualCategory,
          passed: passed,
          latencyMs: sw.elapsedMilliseconds,
          errorMessage: errorMessage,
          createdAt: DateTime.now().toUtc(),
        ),
      );
      savedResults.add(caseRow);
    }

    final total = cases.length;
    final completionRate = total == 0 ? 0.0 : evaluatedCount / total;
    final accuracy =
        evaluatedCount == 0 ? 0.0 : passedCount / evaluatedCount;
    final precision = (truePositives + falsePositives) == 0
        ? 0.0
        : truePositives / (truePositives + falsePositives);
    final recall = (truePositives + falseNegatives) == 0
        ? 0.0
        : truePositives / (truePositives + falseNegatives);
    final f1Score = (precision + recall) == 0
        ? 0.0
        : (2 * precision * recall) / (precision + recall);

    run = await BenchmarkRun.db.updateRow(
      session,
      run.copyWith(
        status: 'COMPLETED',
        evaluatedCases: evaluatedCount,
        passedCases: passedCount,
        failedCases: incorrectCount,
        errorCases: errorCount,
        accuracy: accuracy,
        completionRate: completionRate,
        precision: precision,
        recall: recall,
        f1Score: f1Score,
        falsePositives: falsePositives,
        falseNegatives: falseNegatives,
        completedAt: DateTime.now().toUtc(),
      ),
    );

    return BenchmarkRunDetails(run: run, results: savedResults);
  }

  /// Retrieves a benchmark run and all its case results by [runId].
  Future<BenchmarkRunDetails> getBenchmarkResults(
    Session session,
    int runId, {
    String? adminKey,
  }) async {
    _authorize(session, adminKey);

    final run = await BenchmarkRun.db.findById(session, runId);
    if (run == null) {
      throw ScamAnalysisException(
        code: 'NOT_FOUND',
        message: 'Benchmark run $runId was not found.',
      );
    }

    final results = await BenchmarkCaseResult.db.find(
      session,
      where: (t) => t.runId.equals(runId),
      orderBy: (t) => t.id,
    );

    return BenchmarkRunDetails(run: run, results: results);
  }

  /// Retrieves recent benchmark runs ordered newest first.
  Future<List<BenchmarkRun>> getBenchmarkHistory(
    Session session, {
    String? adminKey,
    int limit = 20,
  }) async {
    _authorize(session, adminKey);

    final safeLimit = limit.clamp(1, 100);
    return await BenchmarkRun.db.find(
      session,
      orderBy: (t) => t.startedAt.desc(),
      limit: safeLimit,
    );
  }

  Future<GeminiAnalysisOutput> _analyzeWithRetry({
    required GeminiScamAnalyzer analyzer,
    required Session session,
    required String inputText,
    required String scanType,
    required String language,
  }) async {
    // 1 initial attempt + up to 3 retries (1s, 2s, 4s exponential backoff).
    const maxRetries = 3;
    for (int attempt = 0; attempt <= maxRetries; attempt++) {
      try {
        return await analyzer.analyze(
          session: session,
          inputText: inputText,
          scanType: scanType,
          language: language,
        );
      } on ScamAnalysisException catch (e) {
        if (!_isTransientError(e) || attempt == maxRetries) {
          rethrow;
        }
        final multiplier = 1 << attempt; // 1, 2, 4
        if (retryBaseDelayMs > 0) {
          await Future<void>.delayed(
            Duration(milliseconds: retryBaseDelayMs * multiplier),
          );
        }
      }
    }
    throw ScamAnalysisException(
      code: 'AI_API_ERROR',
      message: 'Exceeded maximum retry attempts.',
    );
  }

  bool _isTransientError(ScamAnalysisException e) {
    if (e.code == 'AI_NETWORK_ERROR') return true;
    if (e.code != 'AI_API_ERROR') return false;

    final msg = e.message.toLowerCase();
    const transientCodes = ['http 429', 'http 500', 'http 502', 'http 503', 'http 504'];
    if (transientCodes.any(msg.contains)) return true;

    const transientPhrases = [
      'high demand',
      'temporarily unavailable',
      'overloaded',
      'rate limit',
      'rate-limit',
      'try again later',
    ];
    return transientPhrases.any(msg.contains);
  }

  String _normalizeRisk(String raw) {
    final upper = raw.trim().toUpperCase();
    if (upper == 'HIGH' || upper == 'MEDIUM' || upper == 'LOW') {
      return upper;
    }
    return 'MEDIUM';
  }

  bool _isPositiveThreat(String riskLevel) {
    return riskLevel == 'HIGH' || riskLevel == 'MEDIUM';
  }
}
