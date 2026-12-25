import 'package:material_ui/material_ui.dart';
import 'package:shadow_backend_client/shadow_backend_client.dart';

import '../data/benchmark_cases.dart';
import '../services/shadow_api_service.dart';
import '../theme/shadow_theme.dart';
import '../widgets/shadow_widgets.dart';

class TestingLabScreen extends StatefulWidget {
  final ShadowApiService service;

  const TestingLabScreen({super.key, required this.service});

  @override
  State<TestingLabScreen> createState() => _TestingLabScreenState();
}

class _TestingLabScreenState extends State<TestingLabScreen> {
  final TextEditingController _nameController =
      TextEditingController(text: 'SHADOW Evaluation Suite');
  final TextEditingController _adminKeyController = TextEditingController();

  bool _useStandardSuite = false;
  String _caseFilter = 'All';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.service.benchmarkHistory.isEmpty &&
          !widget.service.isBenchmarkLoading) {
        widget.service.loadBenchmarkHistory(
          adminKey: _adminKeyOrNull,
        );
      }
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _adminKeyController.dispose();
    super.dispose();
  }

  String? get _adminKeyOrNull {
    final trimmed = _adminKeyController.text.trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  Future<void> _startBenchmark() async {
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter a benchmark run name.')),
      );
      return;
    }

    final cases = _useStandardSuite
        ? ShadowBenchmarkSuites.standardSuite
        : ShadowBenchmarkSuites.quickSmokeSuite;

    await widget.service.runBenchmark(
      name: name,
      cases: cases,
      adminKey: _adminKeyOrNull,
    );
  }

  @override
  Widget build(BuildContext context) {
    final service = widget.service;
    final selected = service.selectedBenchmark;
    final history = service.benchmarkHistory;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Wrap(
            spacing: 12,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                'Testing Lab',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                  color: ShadowTheme.textPrimary,
                ),
              ),
              DemoModeBadge(customText: 'ADMIN • ISOLATED BENCHMARK'),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            'Evaluate Gemini scam detection accuracy, precision, recall, F1 score, and EN/HI '
            'performance against labeled cases. Stored exclusively in benchmark_run & benchmark_case_result.',
            style: TextStyle(
              fontSize: 13.5,
              color: ShadowTheme.textSecondary,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 20),

          // Runner & Admin Authorization Card
          ShadowCard(
            glow: true,
            gradient: ShadowTheme.heroGradient,
            borderColor: ShadowTheme.borderAccent,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'BENCHMARK EXECUTION CONSOLE',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.4,
                    color: ShadowTheme.textSecondary,
                  ),
                ),
                const SizedBox(height: 12),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final isWide = constraints.maxWidth >= 680;
                    final nameField = TextField(
                      controller: _nameController,
                      decoration: const InputDecoration(
                        labelText: 'Benchmark Run Name',
                        prefixIcon: Icon(
                          Icons.science_outlined,
                          color: ShadowTheme.accentBright,
                        ),
                      ),
                    );
                    final keyField = TextField(
                      controller: _adminKeyController,
                      obscureText: true,
                      decoration: const InputDecoration(
                        labelText: 'Admin Key (required in prod/if set)',
                        hintText: 'Entered at runtime, never stored',
                        prefixIcon: Icon(
                          Icons.admin_panel_settings_outlined,
                          color: ShadowTheme.accentBright,
                        ),
                      ),
                    );

                    if (isWide) {
                      return Row(
                        children: [
                          Expanded(flex: 6, child: nameField),
                          const SizedBox(width: 12),
                          Expanded(flex: 5, child: keyField),
                        ],
                      );
                    }
                    return Column(
                      children: [
                        nameField,
                        const SizedBox(height: 12),
                        keyField,
                      ],
                    );
                  },
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    ChoiceChip(
                      label: Text(
                        'Quick Smoke (${ShadowBenchmarkSuites.quickSmokeSuite.length} cases)',
                      ),
                      selected: !_useStandardSuite,
                      onSelected: (_) =>
                          setState(() => _useStandardSuite = false),
                    ),
                    ChoiceChip(
                      label: Text(
                        'Standard Suite (${ShadowBenchmarkSuites.standardSuite.length} cases)',
                      ),
                      selected: _useStandardSuite,
                      onSelected: (_) =>
                          setState(() => _useStandardSuite = true),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 12,
                  runSpacing: 10,
                  children: [
                    ElevatedButton.icon(
                      onPressed:
                          service.isBenchmarkRunning ? null : _startBenchmark,
                      icon: service.isBenchmarkRunning
                          ? const SizedBox(
                              width: 17,
                              height: 17,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : const Icon(Icons.play_arrow_rounded),
                      label: Text(
                        service.isBenchmarkRunning
                            ? 'RUNNING BENCHMARK...'
                            : 'Start Benchmark',
                      ),
                    ),
                    OutlinedButton.icon(
                      onPressed: service.isBenchmarkLoading
                          ? null
                          : () => service.loadBenchmarkHistory(
                                adminKey: _adminKeyOrNull,
                              ),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: ShadowTheme.accentBright,
                        side: const BorderSide(color: ShadowTheme.borderAccent),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 14,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      icon: const Icon(Icons.refresh_rounded, size: 18),
                      label: const Text('Refresh History'),
                    ),
                  ],
                ),
              ],
            ),
          ),

          if (service.isBenchmarkRunning) ...[
            const SizedBox(height: 20),
            const CyberRadarScanner(
              statusLabel: 'ISOLATED BENCHMARK RUNNING',
              subLabel:
                  'Executing labeled test cases sequentially via Serverpod + Gemini AI with rate-limit pacing...',
            ),
          ],

          if (service.benchmarkError != null && !service.isBenchmarkRunning) ...[
            const SizedBox(height: 20),
            ErrorBannerCard(
              message: service.benchmarkError!,
              onRetry: () => service.loadBenchmarkHistory(
                adminKey: _adminKeyOrNull,
              ),
            ),
          ],

          if (service.isBenchmarkLoading && selected == null) ...[
            const SizedBox(height: 20),
            const ShadowCard(
              child: Center(
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: Column(
                    children: [
                      CircularProgressIndicator(),
                      SizedBox(height: 12),
                      Text(
                        'Loading benchmark metrics from PostgreSQL...',
                        style: TextStyle(color: ShadowTheme.textSecondary),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ] else if (selected == null && !service.isBenchmarkRunning) ...[
            const SizedBox(height: 20),
            const ShadowCard(
              child: Center(
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: Text(
                    'No benchmark runs recorded yet. Click "Start Benchmark" to evaluate the AI pipeline.',
                    style: TextStyle(color: ShadowTheme.textSecondary),
                  ),
                ),
              ),
            ),
          ] else if (selected != null) ...[
            const SizedBox(height: 24),
            _MetricsGrid(run: selected.run),
            if (selected.run.errorCases > 0) ...[
              const SizedBox(height: 14),
              ShadowCard(
                borderColor: ShadowTheme.riskMedium.withValues(alpha: 0.50),
                padding: const EdgeInsets.all(14),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.warning_amber_rounded,
                      color: ShadowTheme.riskMedium,
                      size: 20,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        '${selected.run.errorCases} of ${selected.run.totalCases} test cases could not be evaluated due to API errors '
                        'and were excluded from classification metrics. Accuracy, precision, recall, and F1 are computed on '
                        '${_effectiveEvaluated(selected.run)} successfully evaluated cases.',
                        style: const TextStyle(
                          fontSize: 12.5,
                          color: ShadowTheme.textSecondary,
                          height: 1.45,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 22),
            LayoutBuilder(
              builder: (context, constraints) {
                final sideBySide = constraints.maxWidth >= 860;
                final catChart = _CategoryPerformanceCard(
                  results: selected.results,
                );
                final langCompare = _LanguageComparisonCard(
                  results: selected.results,
                );

                if (sideBySide) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: catChart),
                      const SizedBox(width: 14),
                      Expanded(child: langCompare),
                    ],
                  );
                }
                return Column(
                  children: [
                    catChart,
                    const SizedBox(height: 14),
                    langCompare,
                  ],
                );
              },
            ),
            const SizedBox(height: 24),
            _CaseResultsSection(
              results: selected.results,
              filter: _caseFilter,
              onFilterChanged: (v) => setState(() => _caseFilter = v),
            ),
          ],

          if (history.isNotEmpty) ...[
            const SizedBox(height: 24),
            const SectionHeader(
              title: 'BENCHMARK RUN HISTORY',
              subtitle: 'Stored in PostgreSQL benchmark_run table',
            ),
            const SizedBox(height: 12),
            Column(
              children: history.map((run) {
                final isSelected = selected?.run.id == run.id;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: ShadowCard(
                    onTap: run.id == null
                        ? null
                        : () => service.loadBenchmarkResults(
                              run.id!,
                              adminKey: _adminKeyOrNull,
                            ),
                    borderColor: isSelected
                        ? ShadowTheme.accentBright.withValues(alpha: 0.65)
                        : ShadowTheme.borderSubtle,
                    padding: const EdgeInsets.all(16),
                    child: Wrap(
                      spacing: 12,
                      runSpacing: 8,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      alignment: WrapAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              run.name,
                              style: const TextStyle(
                                fontSize: 14.5,
                                fontWeight: FontWeight.w700,
                                color: ShadowTheme.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              '${run.totalCases} cases • ${run.modelUsed} • ${formatRelativeTime(run.startedAt.toLocal())}',
                              style: const TextStyle(
                                fontSize: 11.5,
                                color: ShadowTheme.textMuted,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            _StatChip(
                              label: 'Acc',
                              value: '${(run.accuracy * 100).toStringAsFixed(0)}%',
                              color: ShadowTheme.accentBright,
                            ),
                            const SizedBox(width: 8),
                            _StatChip(
                              label: 'Comp',
                              value:
                                  '${(_effectiveCompletionRate(run) * 100).toStringAsFixed(0)}%',
                              color: ShadowTheme.riskLow,
                            ),
                            if (run.errorCases > 0) ...[
                              const SizedBox(width: 8),
                              _StatChip(
                                label: 'Err',
                                value: '${run.errorCases}',
                                color: ShadowTheme.riskMedium,
                              ),
                            ],
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ],
      ),
    );
  }
}

int _effectiveEvaluated(BenchmarkRun run) {
  if (run.evaluatedCases > 0 || run.totalCases == 0) {
    return run.evaluatedCases;
  }
  return (run.totalCases - run.errorCases).clamp(0, run.totalCases);
}

double _effectiveCompletionRate(BenchmarkRun run) {
  if (run.totalCases == 0) return 0.0;
  if (run.completionRate > 0) return run.completionRate;
  return _effectiveEvaluated(run) / run.totalCases;
}

class _MetricsGrid extends StatelessWidget {
  final BenchmarkRun run;

  const _MetricsGrid({required this.run});

  @override
  Widget build(BuildContext context) {
    final evaluated = _effectiveEvaluated(run);
    final completionRate = _effectiveCompletionRate(run);
    final incorrect = (evaluated - run.passedCases).clamp(0, evaluated);

    final items = [
      ('Total Cases', '${run.totalCases}', ShadowTheme.textPrimary),
      ('Evaluated', '$evaluated / ${run.totalCases}', ShadowTheme.accentBright),
      (
        'Correct / Incorrect',
        '${run.passedCases} / $incorrect',
        ShadowTheme.textPrimary,
      ),
      (
        'API Errors',
        '${run.errorCases}',
        run.errorCases > 0 ? ShadowTheme.riskMedium : ShadowTheme.riskLow,
      ),
      (
        'Accuracy (n=$evaluated)',
        '${(run.accuracy * 100).toStringAsFixed(1)}%',
        ShadowTheme.riskLow,
      ),
      (
        'Completion Rate',
        '${(completionRate * 100).toStringAsFixed(1)}%',
        ShadowTheme.accentBright,
      ),
      (
        'Precision / Recall',
        '${(run.precision * 100).toStringAsFixed(1)}% / ${(run.recall * 100).toStringAsFixed(1)}%',
        ShadowTheme.accentBright,
      ),
      (
        'F1 Score',
        '${(run.f1Score * 100).toStringAsFixed(1)}%',
        ShadowTheme.riskLow,
      ),
      (
        'FP / FN',
        '${run.falsePositives} / ${run.falseNegatives}',
        ShadowTheme.riskMedium,
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final cols = constraints.maxWidth >= 860
            ? 4
            : constraints.maxWidth >= 520
                ? 2
                : 1;
        final cardWidth = (constraints.maxWidth - (12 * (cols - 1))) / cols;

        return Wrap(
          spacing: 12,
          runSpacing: 12,
          children: items.map((item) {
            return SizedBox(
              width: cardWidth,
              child: ShadowCard(
                padding: const EdgeInsets.all(15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.$1.toUpperCase(),
                      style: const TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.1,
                        color: ShadowTheme.textMuted,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      item.$2,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                        color: item.$3,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        );
      },
    );
  }
}

class _CategoryPerformanceCard extends StatelessWidget {
  final List<BenchmarkCaseResult> results;

  const _CategoryPerformanceCard({required this.results});

  @override
  Widget build(BuildContext context) {
    final grouped = <String, List<BenchmarkCaseResult>>{};
    for (final r in results) {
      grouped.putIfAbsent(r.expectedCategory, () => []).add(r);
    }

    return ShadowCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'CATEGORY-WISE PERFORMANCE',
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.4,
              color: ShadowTheme.textSecondary,
            ),
          ),
          const SizedBox(height: 14),
          if (grouped.isEmpty)
            const Text(
              'No case results available.',
              style: TextStyle(color: ShadowTheme.textMuted),
            )
          else
            Column(
              children: grouped.entries.map((entry) {
                final total = entry.value.length;
                final passed = entry.value.where((e) => e.passed).length;
                final ratio = total == 0 ? 0.0 : passed / total;
                final color = ratio >= 0.8
                    ? ShadowTheme.riskLow
                    : ratio >= 0.5
                        ? ShadowTheme.riskMedium
                        : ShadowTheme.riskHigh;

                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              entry.key,
                              style: const TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w600,
                                color: ShadowTheme.textPrimary,
                              ),
                            ),
                          ),
                          Text(
                            '$passed/$total (${(ratio * 100).toStringAsFixed(0)}%)',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: color,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(6),
                        child: LinearProgressIndicator(
                          value: ratio,
                          minHeight: 8,
                          backgroundColor: ShadowTheme.bgDeep,
                          valueColor: AlwaysStoppedAnimation<Color>(color),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
        ],
      ),
    );
  }
}

class _LanguageComparisonCard extends StatelessWidget {
  final List<BenchmarkCaseResult> results;

  const _LanguageComparisonCard({required this.results});

  @override
  Widget build(BuildContext context) {
    final enCases = results.where((r) => r.language == 'en').toList();
    final hiCases = results.where((r) => r.language == 'hi').toList();

    return ShadowCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'HINDI VS ENGLISH COMPARISON',
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.4,
              color: ShadowTheme.textSecondary,
            ),
          ),
          const SizedBox(height: 14),
          _LangRow(label: 'English (en)', cases: enCases),
          const SizedBox(height: 12),
          _LangRow(label: 'हिन्दी (hi)', cases: hiCases),
        ],
      ),
    );
  }
}

class _LangRow extends StatelessWidget {
  final String label;
  final List<BenchmarkCaseResult> cases;

  const _LangRow({required this.label, required this.cases});

  @override
  Widget build(BuildContext context) {
    final total = cases.length;
    final passed = cases.where((e) => e.passed).length;
    final acc = total == 0 ? 0.0 : passed / total;
    final avgMs = total == 0
        ? 0
        : (cases.map((e) => e.latencyMs).reduce((a, b) => a + b) / total)
            .round();

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: ShadowTheme.bgDeep,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: ShadowTheme.borderSubtle),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: ShadowTheme.textPrimary,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  '$passed/$total passed • Avg ${avgMs}ms',
                  style: const TextStyle(
                    fontSize: 11.5,
                    color: ShadowTheme.textMuted,
                  ),
                ),
              ],
            ),
          ),
          Text(
            total == 0 ? 'N/A' : '${(acc * 100).toStringAsFixed(0)}%',
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w900,
              color: ShadowTheme.accentBright,
            ),
          ),
        ],
      ),
    );
  }
}

class _CaseResultsSection extends StatelessWidget {
  final List<BenchmarkCaseResult> results;
  final String filter;
  final ValueChanged<String> onFilterChanged;

  const _CaseResultsSection({
    required this.results,
    required this.filter,
    required this.onFilterChanged,
  });

  @override
  Widget build(BuildContext context) {
    final filtered = switch (filter) {
      'Passed' => results.where((r) => r.passed).toList(),
      'Failed' =>
        results.where((r) => !r.passed && r.errorMessage == null).toList(),
      'Errors' => results.where((r) => r.errorMessage != null).toList(),
      _ => results,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'INDIVIDUAL TEST CASE RESULTS',
          subtitle: '${filtered.length} of ${results.length} cases shown',
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          children: ['All', 'Passed', 'Failed', 'Errors'].map((f) {
            return FilterChip(
              label: Text(f),
              selected: filter == f,
              onSelected: (_) => onFilterChanged(f),
            );
          }).toList(),
        ),
        const SizedBox(height: 12),
        Column(
          children: filtered.map((c) {
            final isError = c.errorMessage != null;
            final statusColor = c.passed
                ? ShadowTheme.riskLow
                : isError
                    ? ShadowTheme.riskMedium
                    : ShadowTheme.riskHigh;
            final statusText = c.passed ? 'PASS' : (isError ? 'ERROR' : 'FAIL');
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: ShadowCard(
                padding: const EdgeInsets.all(16),
                borderColor: statusColor.withValues(alpha: 0.35),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        _StatChip(
                          label: c.caseCode,
                          value: statusText,
                          color: statusColor,
                        ),
                        _StatChip(
                          label: 'Expected',
                          value: c.expectedRiskLevel,
                          color: ShadowTheme.textSecondary,
                        ),
                        _StatChip(
                          label: 'Actual',
                          value: c.actualRiskLevel ?? 'ERR',
                          color: statusColor,
                        ),
                        _StatChip(
                          label: c.language.toUpperCase(),
                          value: '${c.latencyMs}ms',
                          color: ShadowTheme.accentBright,
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      c.inputText,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                        color: ShadowTheme.textSecondary,
                        height: 1.45,
                      ),
                    ),
                    if (c.errorMessage != null) ...[
                      const SizedBox(height: 6),
                      Text(
                        'Error: ${c.errorMessage}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: ShadowTheme.riskHigh,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

class _StatChip extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _StatChip({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: ShadowTheme.bgDeep,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Text(
        '$label: $value',
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: color,
        ),
      ),
    );
  }
}
