import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shadow_app/main.dart';
import 'package:shadow_app/services/shadow_api_service.dart';
import 'package:shadow_backend_client/shadow_backend_client.dart';

class FakeScamBackendGateway implements ScamBackendGateway {
  final List<ScamScanRecord> _records = [];
  final List<CommunityReport> _communityReports = [];
  final List<BenchmarkRunDetails> _benchmarks = [];
  bool shouldFailNextAnalyze = false;
  int _nextId = 1;
  int _nextReportId = 1;
  int _nextBenchId = 1;

  @override
  Future<ScamScanRecord> analyzeScam(
    String inputText, {
    required String scanType,
    required String language,
  }) async {
    if (shouldFailNextAnalyze) {
      shouldFailNextAnalyze = false;
      throw ScamAnalysisException(
        code: 'API_KEY_MISSING',
        message: 'GEMINI_API_KEY is not configured on the server.',
      );
    }

    final record = ScamScanRecord(
      id: _nextId++,
      scanType: scanType,
      inputText: inputText,
      language: language,
      riskLevel: 'HIGH',
      scamCategory: scanType == 'link'
          ? 'Phishing / Raw IP URL'
          : 'Banking / KYC Phishing',
      indicators: const [
        'Urgency and credential solicitation detected',
      ],
      explanation: language == 'hi'
          ? 'यह संदेश संदिग्ध प्रतीत होता है। कृपया सत्यापन करें।'
          : 'Advisory: This input shows common fraud indicators. Verify independently.',
      safetyActions: const [
        'Do not click links or share OTPs.',
      ],
      modelUsed: 'gemini-3.5-flash-lite',
      createdAt: DateTime.now().toUtc(),
    );
    _records.insert(0, record);
    return record;
  }

  @override
  Future<List<ScamScanRecord>> getScanHistory({int limit = 50}) async {
    return _records.take(limit).toList();
  }

  @override
  Future<int> clearScanHistory() async {
    final count = _records.length;
    _records.clear();
    return count;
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
    final report = CommunityReport(
      id: _nextReportId++,
      reportTitle: reportTitle,
      scamType: scamType,
      description: description,
      suspiciousContent: suspiciousContent,
      platform: platform,
      language: language,
      riskLevel: riskLevel,
      status: 'REPORTED',
      createdAt: DateTime.now().toUtc(),
    );
    _communityReports.insert(0, report);
    return report;
  }

  @override
  Future<List<CommunityReport>> getCommunityReports({
    String? scamType,
    int limit = 50,
  }) async {
    return _communityReports.take(limit).toList();
  }

  @override
  Future<CommunityStatistics> getCommunityStatistics() async {
    final counts = <String, int>{};
    for (final r in _communityReports) {
      counts[r.scamType] = (counts[r.scamType] ?? 0) + 1;
    }
    return CommunityStatistics(
      totalReports: _communityReports.length,
      highRiskReports:
          _communityReports.where((r) => r.riskLevel == 'HIGH').length,
      mediumRiskReports:
          _communityReports.where((r) => r.riskLevel == 'MEDIUM').length,
      lowRiskReports:
          _communityReports.where((r) => r.riskLevel == 'LOW').length,
      topCategory: counts.isEmpty ? 'None' : counts.keys.first,
      categoryCounts: counts,
    );
  }

  @override
  Future<BenchmarkRunDetails> startBenchmark(
    String name,
    List<BenchmarkTestCase> cases, {
    String? adminKey,
    int delayMs = 200,
  }) async {
    final runId = _nextBenchId++;
    final results = cases.asMap().entries.map((entry) {
      final tc = entry.value;
      return BenchmarkCaseResult(
        id: entry.key + 1,
        runId: runId,
        caseCode: tc.caseCode,
        scanType: tc.scanType,
        language: tc.language,
        inputText: tc.inputText,
        expectedRiskLevel: tc.expectedRiskLevel,
        actualRiskLevel: tc.expectedRiskLevel,
        expectedCategory: tc.expectedCategory,
        actualCategory: tc.expectedCategory,
        passed: true,
        latencyMs: 120,
        createdAt: DateTime.now().toUtc(),
      );
    }).toList();

    final run = BenchmarkRun(
      id: runId,
      name: name,
      modelUsed: 'gemini-3.5-flash-lite',
      status: 'COMPLETED',
      totalCases: cases.length,
      evaluatedCases: cases.length,
      passedCases: cases.length,
      failedCases: 0,
      errorCases: 0,
      accuracy: 1.0,
      completionRate: 1.0,
      precision: 1.0,
      recall: 1.0,
      f1Score: 1.0,
      falsePositives: 0,
      falseNegatives: 0,
      startedAt: DateTime.now().toUtc(),
      completedAt: DateTime.now().toUtc(),
    );

    final details = BenchmarkRunDetails(run: run, results: results);
    _benchmarks.insert(0, details);
    return details;
  }

  @override
  Future<BenchmarkRunDetails> getBenchmarkResults(
    int runId, {
    String? adminKey,
  }) async {
    return _benchmarks.firstWhere((b) => b.run.id == runId);
  }

  @override
  Future<List<BenchmarkRun>> getBenchmarkHistory({
    String? adminKey,
    int limit = 20,
  }) async {
    return _benchmarks.map((b) => b.run).take(limit).toList();
  }

  @override
  Future<DashboardSummary> getDashboardSummary() async {
    return DashboardSummary(
      totalScans: _records.length,
      highRiskScans: _records.where((r) => r.riskLevel == 'HIGH').length,
      mediumRiskScans: _records.where((r) => r.riskLevel == 'MEDIUM').length,
      lowRiskScans: _records.where((r) => r.riskLevel == 'LOW').length,
      messageScans: _records.where((r) => r.scanType == 'message').length,
      linkScans: _records.where((r) => r.scanType == 'link').length,
      totalCommunityReports: _communityReports.length,
      totalBenchmarkRuns: _benchmarks.length,
      latestBenchmarkRun: _benchmarks.isEmpty ? null : _benchmarks.first.run,
      recentScans: _records
          .take(5)
          .map(
            (r) => RecentScanSummary(
              id: r.id,
              scanType: r.scanType,
              riskLevel: r.riskLevel,
              scamCategory: r.scamCategory,
              language: r.language,
              createdAt: r.createdAt,
            ),
          )
          .toList(),
      recentReports: _communityReports.take(5).toList(),
    );
  }

  @override
  bool get isAuthenticated => true;

  @override
  Client? get authClient => null;

  @override
  Future<void> initializeAuth() async {}

  @override
  Future<void> signOut() async {}

  @override
  void close() {}
}

Future<void> _pumpAppFrames(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 450));
}

void main() {
  testWidgets('Desktop layout renders all 6 screens, Gemini results, and errors',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final gateway = FakeScamBackendGateway();
    final service = ShadowApiService(gateway: gateway);
    addTearDown(service.dispose);

    await tester.pumpWidget(ShadowApp(service: service));
    await _pumpAppFrames(tester);

    // 1. Dashboard
    expect(find.text('SHADOW'), findsWidgets);
    expect(find.text('Detect. Understand. Prevent.'), findsOneWidget);
    expect(find.text('COMMAND CENTER • ONLINE'), findsOneWidget);
    expect(find.text('Total Scans'), findsOneWidget);
    expect(find.text('BENCHMARK STATISTICS'), findsOneWidget);
    expect(find.text('RECENT SCANS'), findsOneWidget);
    expect(find.text('RECENT COMMUNITY REPORTS'), findsOneWidget);

    // 2. AI Scam Scanner (Success + Error state)
    await tester.tap(find.text('AI Scam Scanner').first);
    await _pumpAppFrames(tester);
    await tester.tap(find.text('KYC Block SMS'));
    await _pumpAppFrames(tester);
    await tester.tap(find.text('ANALYZE MESSAGE'));
    await _pumpAppFrames(tester);
    expect(find.text('HIGH RISK'), findsWidgets);
    expect(find.text('Banking / KYC Phishing'), findsOneWidget);

    gateway.shouldFailNextAnalyze = true;
    await tester.tap(find.text('ANALYZE MESSAGE'));
    await _pumpAppFrames(tester);
    expect(find.text('Analysis Could Not Be Completed'), findsOneWidget);

    // 3. Link Inspector
    await tester.tap(find.text('Link Inspector').first);
    await _pumpAppFrames(tester);
    await tester.tap(find.text('Raw IP URL'));
    await _pumpAppFrames(tester);
    await tester.tap(find.text('INSPECT LINK'));
    await _pumpAppFrames(tester);
    expect(find.text('Phishing / Raw IP URL'), findsOneWidget);

    // 4. Community Intelligence (submit report & verify persistence)
    await tester.tap(find.text('Community Intel').first);
    await _pumpAppFrames(tester);
    expect(find.text('Community Intelligence'), findsOneWidget);
    await tester.tap(find.text('Report Scam'));
    await _pumpAppFrames(tester);
    await tester.enterText(
      find.widgetWithText(TextField, 'Report Title'),
      'Fake Bank SMS Alert',
    );
    await tester.enterText(
      find.widgetWithText(TextField, 'Description'),
      'Claims account blocked and asks for OTP.',
    );
    await tester.tap(find.text('Submit Report'));
    await _pumpAppFrames(tester);
    expect(find.text('Fake Bank SMS Alert'), findsOneWidget);
    expect(find.text('Total Reports: 1'), findsOneWidget);

    // 5. Scam Response Assistant (8 scenarios, checklist, Hindi toggle)
    await tester.tap(find.text('Scam Assistant').first);
    await _pumpAppFrames(tester);
    expect(find.text('1930'), findsOneWidget);
    expect(find.text('112'), findsOneWidget);
    expect(find.text('UPI Collect / QR Code Fraud'), findsOneWidget);
    expect(find.text('Digital Arrest / Threatening Calls'), findsOneWidget);
    await tester.ensureVisible(find.text('Transaction / UTR ID'));
    await tester.tap(find.text('Transaction / UTR ID'));
    await _pumpAppFrames(tester);
    await tester.ensureVisible(find.text('हिन्दी (Hindi)'));
    await tester.tap(find.text('हिन्दी (Hindi)'));
    await _pumpAppFrames(tester);
    expect(find.text('स्कैम रिस्पॉन्स असिस्टेंट'), findsOneWidget);
    await tester.tap(find.text('English'));
    await _pumpAppFrames(tester);

    // 6. Scan History (shows persisted records)
    await tester.tap(find.text('Scan History').first);
    await _pumpAppFrames(tester);
    expect(find.text('Banking / KYC Phishing'), findsOneWidget);
    expect(find.text('Phishing / Raw IP URL'), findsOneWidget);

    // 7. Testing Lab (Start Benchmark & render metrics)
    await tester.ensureVisible(find.text('Testing Lab').first);
    await tester.tap(find.text('Testing Lab').first);
    await _pumpAppFrames(tester);
    expect(find.text('Start Benchmark'), findsOneWidget);
    await tester.tap(find.text('Start Benchmark'));
    await _pumpAppFrames(tester);
    expect(find.text('100.0%'), findsWidgets);
    expect(find.text('COMPLETION RATE'), findsOneWidget);
    expect(find.text('API ERRORS'), findsOneWidget);
    expect(find.text('EVALUATED'), findsOneWidget);
    expect(find.text('CATEGORY-WISE PERFORMANCE'), findsOneWidget);
    expect(find.text('HINDI VS ENGLISH COMPARISON'), findsOneWidget);
  });

  testWidgets('Mobile layout renders bottom nav and all 6 screens cleanly',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final service = ShadowApiService(gateway: FakeScamBackendGateway());
    addTearDown(service.dispose);

    await tester.pumpWidget(ShadowApp(service: service));
    await _pumpAppFrames(tester);

    expect(find.text('Your Digital Safety Starts Here.'), findsOneWidget);

    for (final shortLabel in [
      'Scanner',
      'Links',
      'Community',
      'Assist',
      'History',
      'Lab',
    ]) {
      await tester.tap(find.text(shortLabel));
      await _pumpAppFrames(tester);
    }

    expect(find.text('Testing Lab'), findsWidgets);
  });

  testWidgets('Tablet 768x1024 layout renders NavigationRail and all 6 screens',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(768, 1024);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final service = ShadowApiService(gateway: FakeScamBackendGateway());
    addTearDown(service.dispose);

    await tester.pumpWidget(ShadowApp(service: service));
    await _pumpAppFrames(tester);

    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.text('Your Digital Safety Starts Here.'), findsOneWidget);

    for (final shortLabel in [
      'Scanner',
      'Links',
      'Community',
      'Assist',
      'History',
      'Lab',
    ]) {
      await tester.tap(find.text(shortLabel));
      await _pumpAppFrames(tester);
    }

    expect(find.text('Testing Lab'), findsWidgets);
  });

  testWidgets('Reduced motion preference stops continuous wallpaper animations',
      (WidgetTester tester) async {
    final service = ShadowApiService(gateway: FakeScamBackendGateway());
    addTearDown(service.dispose);

    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(
          size: Size(1280, 800),
          disableAnimations: true,
        ),
        child: ShadowApp(service: service),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('SHADOW'), findsWidgets);
  });
}
