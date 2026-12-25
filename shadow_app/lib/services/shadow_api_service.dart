import 'package:flutter/foundation.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';
import 'package:shadow_backend_client/shadow_backend_client.dart';

import '../models/shadow_models.dart';

class ShadowApiException implements Exception {
  final String message;
  final String code;

  const ShadowApiException(this.message, {this.code = 'UNKNOWN'});

  @override
  String toString() => message;
}

abstract class ScamBackendGateway {
  Future<ScamScanRecord> analyzeScam(
    String inputText, {
    required String scanType,
    required String language,
  });

  Future<List<ScamScanRecord>> getScanHistory({int limit = 50});

  Future<int> clearScanHistory();

  Future<CommunityReport> submitCommunityReport({
    required String reportTitle,
    required String scamType,
    required String description,
    String? suspiciousContent,
    required String platform,
    String language = 'en',
    String riskLevel = 'HIGH',
  });

  Future<List<CommunityReport>> getCommunityReports({
    String? scamType,
    int limit = 50,
  });

  Future<CommunityStatistics> getCommunityStatistics();

  Future<BenchmarkRunDetails> startBenchmark(
    String name,
    List<BenchmarkTestCase> cases, {
    String? adminKey,
    int delayMs = 200,
  });

  Future<BenchmarkRunDetails> getBenchmarkResults(
    int runId, {
    String? adminKey,
  });

  Future<List<BenchmarkRun>> getBenchmarkHistory({
    String? adminKey,
    int limit = 20,
  });

  Future<DashboardSummary> getDashboardSummary();

  bool get isAuthenticated;

  Client? get authClient;

  Future<void> initializeAuth();

  Future<void> signOut();

  void close();
}

class ServerpodScamGateway implements ScamBackendGateway {
  final Client _client;

  ServerpodScamGateway({String? baseUrl})
      : _client = Client(
          baseUrl ??
              const String.fromEnvironment(
                'SHADOW_API_URL',
                defaultValue: 'http://localhost:8080/',
              ),
        )
          ..connectivityMonitor = FlutterConnectivityMonitor()
          ..authSessionManager = FlutterAuthSessionManager();

  @override
  bool get isAuthenticated => _client.auth.isAuthenticated;

  @override
  Client? get authClient => _client;

  @override
  Future<void> initializeAuth() async {
    await _client.auth.initialize();
  }

  @override
  Future<void> signOut() async {
    await _client.auth.signOutDevice();
  }

  @override
  Future<ScamScanRecord> analyzeScam(
    String inputText, {
    required String scanType,
    required String language,
  }) async {
    return await _client.scam.analyzeScam(
      inputText,
      scanType: scanType,
      language: language,
    );
  }

  @override
  Future<List<ScamScanRecord>> getScanHistory({int limit = 50}) async {
    return await _client.scam.getScanHistory(limit: limit);
  }

  @override
  Future<int> clearScanHistory() async {
    return await _client.scam.clearScanHistory();
  }

  @override
  Future<CommunityReport> submitCommunityReport({
    required String reportTitle,
    required String scamType,
    required String description,
    String? suspiciousContent,
    required String platform,
    String language = 'en',
    String riskLevel = 'HIGH',
  }) async {
    return await _client.community.submitReport(
      reportTitle: reportTitle,
      scamType: scamType,
      description: description,
      suspiciousContent: suspiciousContent,
      platform: platform,
      language: language,
      riskLevel: riskLevel,
    );
  }

  @override
  Future<List<CommunityReport>> getCommunityReports({
    String? scamType,
    int limit = 50,
  }) async {
    return await _client.community.getReports(
      scamType: scamType,
      limit: limit,
    );
  }

  @override
  Future<CommunityStatistics> getCommunityStatistics() async {
    return await _client.community.getCommunityStatistics();
  }

  @override
  Future<BenchmarkRunDetails> startBenchmark(
    String name,
    List<BenchmarkTestCase> cases, {
    String? adminKey,
    int delayMs = 200,
  }) async {
    return await _client.benchmark.startBenchmark(
      name,
      cases,
      adminKey: adminKey,
      delayMs: delayMs,
    );
  }

  @override
  Future<BenchmarkRunDetails> getBenchmarkResults(
    int runId, {
    String? adminKey,
  }) async {
    return await _client.benchmark.getBenchmarkResults(
      runId,
      adminKey: adminKey,
    );
  }

  @override
  Future<List<BenchmarkRun>> getBenchmarkHistory({
    String? adminKey,
    int limit = 20,
  }) async {
    return await _client.benchmark.getBenchmarkHistory(
      adminKey: adminKey,
      limit: limit,
    );
  }

  @override
  Future<DashboardSummary> getDashboardSummary() async {
    return await _client.dashboard.getDashboardSummary();
  }

  @override
  void close() {
    _client.close();
  }
}

/// Manages real Serverpod + Gemini AI scam analysis, PostgreSQL scan history,
/// persistent PostgreSQL community reports, and isolated Testing Lab runs.
class ShadowApiService extends ChangeNotifier {
  final ScamBackendGateway _gateway;
  final List<ScanResult> _history = [];
  final List<CommunityReportItem> _reports = [];
  final List<BenchmarkRun> _benchmarkHistory = [];

  bool _isHistoryLoading = false;
  String? _historyError;
  String _preferredLanguage = 'en';

  CommunityStatistics? _communityStats;
  bool _isCommunityLoading = false;
  bool _isCommunitySubmitting = false;
  String? _communityError;

  BenchmarkRunDetails? _selectedBenchmark;
  bool _isBenchmarkLoading = false;
  bool _isBenchmarkRunning = false;
  String? _benchmarkError;

  DashboardSummary? _dashboardSummary;
  bool _isDashboardLoading = false;
  String? _dashboardError;

  ShadowApiService({ScamBackendGateway? gateway})
      : _gateway = gateway ?? ServerpodScamGateway() {
    _gateway.authClient?.auth.authInfoListenable
        .addListener(_onAuthStateChanged);
  }

  void _onAuthStateChanged() {
    notifyListeners();
    if (isAuthenticated) {
      loadDashboardSummary();
      loadHistory();
    } else {
      _history.clear();
      _dashboardSummary = null;
      notifyListeners();
    }
  }

  bool get isAuthenticated => _gateway.isAuthenticated;
  Client? get authClient => _gateway.authClient;

  Future<void> initializeAuthAndLoad() async {
    await _gateway.initializeAuth();
    notifyListeners();
    if (isAuthenticated) {
      await Future.wait([
        loadDashboardSummary(),
        loadHistory(),
      ]);
    }
    await loadCommunityReports();
  }

  Future<void> signOut() async {
    await _gateway.signOut();
    _history.clear();
    _dashboardSummary = null;
    notifyListeners();
  }

  List<ScanResult> get history => List.unmodifiable(_history);
  List<CommunityReportItem> get reports => List.unmodifiable(_reports);
  bool get isHistoryLoading => _isHistoryLoading;
  String? get historyError => _historyError;
  String get preferredLanguage => _preferredLanguage;

  CommunityStatistics? get communityStats => _communityStats;
  bool get isCommunityLoading => _isCommunityLoading;
  bool get isCommunitySubmitting => _isCommunitySubmitting;
  String? get communityError => _communityError;

  List<BenchmarkRun> get benchmarkHistory =>
      List.unmodifiable(_benchmarkHistory);
  BenchmarkRunDetails? get selectedBenchmark => _selectedBenchmark;
  bool get isBenchmarkLoading => _isBenchmarkLoading;
  bool get isBenchmarkRunning => _isBenchmarkRunning;
  String? get benchmarkError => _benchmarkError;

  DashboardSummary? get dashboardSummary => _dashboardSummary;
  bool get isDashboardLoading => _isDashboardLoading;
  String? get dashboardError => _dashboardError;

  void setPreferredLanguage(String lang) {
    final normalized = lang == 'hi' ? 'hi' : 'en';
    if (_preferredLanguage != normalized) {
      _preferredLanguage = normalized;
      notifyListeners();
    }
  }

  Future<void> loadDashboardSummary() async {
    _isDashboardLoading = true;
    _dashboardError = null;
    notifyListeners();

    try {
      _dashboardSummary = await _gateway.getDashboardSummary();
      _dashboardError = null;
    } catch (e) {
      _dashboardError = _formatError(e);
    } finally {
      _isDashboardLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadHistory() async {
    _isHistoryLoading = true;
    _historyError = null;
    notifyListeners();

    try {
      final records = await _gateway.getScanHistory(limit: 50);
      _history
        ..clear()
        ..addAll(records.map(ScanResult.fromServerpod));
      _historyError = null;
    } catch (e) {
      _historyError = _formatError(e);
    } finally {
      _isHistoryLoading = false;
      notifyListeners();
    }
  }

  Future<ScanResult> analyzeInput({
    required String inputText,
    required ScanType scanType,
    String? language,
  }) async {
    final lang = language ?? _preferredLanguage;
    try {
      final record = await _gateway.analyzeScam(
        inputText,
        scanType: scanType.apiValue,
        language: lang,
      );
      final result = ScanResult.fromServerpod(record);
      _history.insert(0, result);
      _historyError = null;
      notifyListeners();
      loadDashboardSummary();
      return result;
    } on ScamAnalysisException catch (e) {
      throw ShadowApiException(e.message, code: e.code);
    } catch (e) {
      throw ShadowApiException(_formatError(e), code: 'CONNECTION_ERROR');
    }
  }

  Future<void> clearHistory() async {
    try {
      await _gateway.clearScanHistory();
      _history.clear();
      _historyError = null;
      notifyListeners();
      loadDashboardSummary();
    } catch (e) {
      throw ShadowApiException(_formatError(e), code: 'CONNECTION_ERROR');
    }
  }

  Future<void> loadCommunityReports({String? scamType}) async {
    _isCommunityLoading = true;
    _communityError = null;
    notifyListeners();

    try {
      final results = await Future.wait([
        _gateway.getCommunityReports(scamType: scamType, limit: 50),
        _gateway.getCommunityStatistics(),
      ]);
      final records = results[0] as List<CommunityReport>;
      final stats = results[1] as CommunityStatistics;

      _reports
        ..clear()
        ..addAll(records.map(CommunityReportItem.fromServerpod));
      _communityStats = stats;
      _communityError = null;
    } catch (e) {
      _communityError = _formatError(e);
    } finally {
      _isCommunityLoading = false;
      notifyListeners();
    }
  }

  Future<CommunityReportItem> submitCommunityReport({
    required String reportTitle,
    required String scamType,
    required String description,
    String? suspiciousContent,
    required String platform,
    required String language,
    required RiskLevel riskLevel,
  }) async {
    _isCommunitySubmitting = true;
    notifyListeners();

    try {
      final record = await _gateway.submitCommunityReport(
        reportTitle: reportTitle,
        scamType: scamType,
        description: description,
        suspiciousContent: suspiciousContent,
        platform: platform,
        language: language,
        riskLevel: riskLevel.apiValue,
      );
      final item = CommunityReportItem.fromServerpod(record);
      _reports.insert(0, item);
      _communityError = null;
      _communityStats = await _gateway.getCommunityStatistics();
      loadDashboardSummary();
      return item;
    } on ScamAnalysisException catch (e) {
      throw ShadowApiException(e.message, code: e.code);
    } catch (e) {
      throw ShadowApiException(_formatError(e), code: 'CONNECTION_ERROR');
    } finally {
      _isCommunitySubmitting = false;
      notifyListeners();
    }
  }

  Future<void> loadBenchmarkHistory({String? adminKey}) async {
    _isBenchmarkLoading = true;
    _benchmarkError = null;
    notifyListeners();

    try {
      final runs = await _gateway.getBenchmarkHistory(
        adminKey: adminKey,
        limit: 20,
      );
      _benchmarkHistory
        ..clear()
        ..addAll(runs);
      if (_selectedBenchmark == null && runs.isNotEmpty && runs.first.id != null) {
        _selectedBenchmark = await _gateway.getBenchmarkResults(
          runs.first.id!,
          adminKey: adminKey,
        );
      }
      _benchmarkError = null;
    } catch (e) {
      _benchmarkError = _formatError(e);
    } finally {
      _isBenchmarkLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadBenchmarkResults(int runId, {String? adminKey}) async {
    _isBenchmarkLoading = true;
    _benchmarkError = null;
    notifyListeners();

    try {
      _selectedBenchmark = await _gateway.getBenchmarkResults(
        runId,
        adminKey: adminKey,
      );
      _benchmarkError = null;
    } catch (e) {
      _benchmarkError = _formatError(e);
    } finally {
      _isBenchmarkLoading = false;
      notifyListeners();
    }
  }

  Future<BenchmarkRunDetails?> runBenchmark({
    required String name,
    required List<BenchmarkTestCase> cases,
    String? adminKey,
    int delayMs = 200,
  }) async {
    _isBenchmarkRunning = true;
    _benchmarkError = null;
    notifyListeners();

    try {
      final details = await _gateway.startBenchmark(
        name,
        cases,
        adminKey: adminKey,
        delayMs: delayMs,
      );
      _selectedBenchmark = details;
      _benchmarkHistory.removeWhere((r) => r.id == details.run.id);
      _benchmarkHistory.insert(0, details.run);
      _benchmarkError = null;
      loadDashboardSummary();
      return details;
    } catch (e) {
      _benchmarkError = _formatError(e);
      return null;
    } finally {
      _isBenchmarkRunning = false;
      notifyListeners();
    }
  }

  String _formatError(Object error) {
    if (error is ScamAnalysisException) {
      return error.message;
    }
    final raw = error.toString();
    if (raw.contains('SocketException') ||
        raw.contains('Failed to fetch') ||
        raw.contains('Connection refused') ||
        raw.contains('XMLHttpRequest')) {
      return 'Could not connect to SHADOW Serverpod backend (http://localhost:8080). '
          'Make sure the Serverpod server is running.';
    }
    return raw;
  }

  @override
  void dispose() {
    _gateway.authClient?.auth.authInfoListenable
        .removeListener(_onAuthStateChanged);
    _gateway.close();
    super.dispose();
  }
}
