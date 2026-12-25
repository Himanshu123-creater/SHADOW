import 'package:material_ui/material_ui.dart';
import 'package:shadow_backend_client/shadow_backend_client.dart';

import '../models/shadow_models.dart';
import '../services/shadow_api_service.dart';
import '../theme/shadow_theme.dart';
import '../widgets/shadow_widgets.dart';

class DashboardScreen extends StatelessWidget {
  final ShadowApiService service;
  final ValueChanged<int> onNavigate;

  const DashboardScreen({
    super.key,
    required this.service,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    final summary = service.dashboardSummary;
    final totalScans = summary?.totalScans ?? service.history.length;
    final highRiskCount = summary?.highRiskScans ??
        service.history.where((s) => s.riskLevel == RiskLevel.high).length;
    final mediumRiskCount = summary?.mediumRiskScans ??
        service.history.where((s) => s.riskLevel == RiskLevel.medium).length;
    final lowRiskCount = summary?.lowRiskScans ??
        service.history.where((s) => s.riskLevel == RiskLevel.low).length;
    final messageScans = summary?.messageScans ??
        service.history.where((s) => s.type == ScanType.message).length;
    final linkScans = summary?.linkScans ??
        service.history.where((s) => s.type == ScanType.link).length;
    final reportsCount =
        summary?.totalCommunityReports ?? service.reports.length;
    final benchmarkRunsCount =
        summary?.totalBenchmarkRuns ?? service.benchmarkHistory.length;
    final latestBenchmark = summary?.latestBenchmarkRun;

    final recentScans = summary != null
        ? summary.recentScans
            .map(
              (s) => _RecentScanRowData(
                type: ScanTypeInfo.fromApi(s.scanType),
                scamCategory: s.scamCategory,
                riskLevel: RiskLevelInfo.fromApi(s.riskLevel),
                timestamp: s.createdAt.toLocal(),
              ),
            )
            .toList()
        : service.history
            .take(5)
            .map(
              (s) => _RecentScanRowData(
                type: s.type,
                scamCategory: s.scamCategory,
                riskLevel: s.riskLevel,
                timestamp: s.timestamp,
              ),
            )
            .toList();
    final recentReports = summary != null
        ? summary.recentReports.map(CommunityReportItem.fromServerpod).toList()
        : service.reports.take(5).toList();

    final String backendStatusValue;
    final Color backendStatusColor;
    if (service.isDashboardLoading || service.isHistoryLoading) {
      backendStatusValue = 'Syncing';
      backendStatusColor = ShadowTheme.infoCyan;
    } else if (service.dashboardError != null || service.historyError != null) {
      backendStatusValue = 'Offline';
      backendStatusColor = ShadowTheme.riskHigh;
    } else {
      backendStatusValue = 'Online';
      backendStatusColor = ShadowTheme.riskLow;
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Command Center Hero Banner
          ShadowCard(
            glow: true,
            gradient: ShadowTheme.heroGradient,
            borderColor: ShadowTheme.borderAccent,
            padding: const EdgeInsets.all(26),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 12,
                  runSpacing: 10,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    const ShadowBrandMark(),
                    DemoModeBadge(
                      customText:
                          'COMMAND CENTER • ${backendStatusValue.toUpperCase()}',
                      dotColor: backendStatusColor,
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                const Text(
                  'Your Digital Safety Starts Here.',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                    color: ShadowTheme.textPrimary,
                    height: 1.18,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Detect. Understand. Prevent.',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.2,
                    color: ShadowTheme.accentBright,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Inspect suspicious SMS, WhatsApp messages, and URLs with server-side Gemini AI, '
                  'track real-time PostgreSQL threat telemetry, and act quickly with India cybercrime guidance.',
                  style: TextStyle(
                    fontSize: 14,
                    color: ShadowTheme.textSecondary,
                    height: 1.55,
                  ),
                ),
                const SizedBox(height: 22),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    ElevatedButton.icon(
                      onPressed: () => onNavigate(1),
                      icon: const Icon(Icons.radar_rounded, size: 19),
                      label: const Text('Scan Suspicious Message'),
                    ),
                    OutlinedButton.icon(
                      onPressed: () => onNavigate(2),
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
                      icon: const Icon(Icons.link_rounded, size: 19),
                      label: const Text('Inspect a URL'),
                    ),
                    OutlinedButton.icon(
                      onPressed: () => onNavigate(4),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: ShadowTheme.riskHigh,
                        side: BorderSide(
                          color: ShadowTheme.riskHigh.withValues(alpha: 0.45),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 14,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      icon: const Icon(Icons.emergency_rounded, size: 18),
                      label: const Text('India 1930 Help'),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 26),

          // Security Overview Header + Refresh
          SectionHeader(
            title: 'SECURITY OVERVIEW',
            subtitle: 'Real-time PostgreSQL counts across all SHADOW tables',
            trailing: OutlinedButton.icon(
              onPressed: service.isDashboardLoading
                  ? null
                  : () => service.loadDashboardSummary(),
              style: OutlinedButton.styleFrom(
                foregroundColor: ShadowTheme.accentBright,
                side: const BorderSide(color: ShadowTheme.borderAccent),
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              icon: const Icon(Icons.refresh_rounded, size: 17),
              label: const Text('Refresh'),
            ),
          ),

          if (service.isDashboardLoading) ...[
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: const LinearProgressIndicator(
                minHeight: 3,
                backgroundColor: ShadowTheme.bgDeep,
                valueColor:
                    AlwaysStoppedAnimation<Color>(ShadowTheme.accentBright),
              ),
            ),
          ],

          if (service.dashboardError != null) ...[
            const SizedBox(height: 14),
            ErrorBannerCard(
              message: service.dashboardError!,
              onRetry: () => service.loadDashboardSummary(),
            ),
          ],

          const SizedBox(height: 14),
          LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth >= 720;
              final cards = [
                _OverviewMetricCard(
                  icon: Icons.history_edu_rounded,
                  label: 'Total Scans',
                  value: '$totalScans',
                  note: 'PostgreSQL scam_scan_record',
                  accent: ShadowTheme.accentPrimary,
                ),
                _OverviewMetricCard(
                  icon: Icons.gpp_maybe_rounded,
                  label: 'High-Risk Flags',
                  value: '$highRiskCount',
                  note: 'Detected HIGH risk scans',
                  accent: ShadowTheme.riskHigh,
                ),
                _OverviewMetricCard(
                  icon: Icons.groups_rounded,
                  label: 'Community Reports',
                  value: '$reportsCount',
                  note: 'PostgreSQL community_report',
                  accent: ShadowTheme.riskMedium,
                ),
                _OverviewMetricCard(
                  icon: Icons.science_rounded,
                  label: 'Benchmark Runs',
                  value: '$benchmarkRunsCount',
                  note: latestBenchmark != null
                      ? 'Latest Acc: ${(latestBenchmark.accuracy * 100).toStringAsFixed(0)}%'
                      : 'No benchmark runs yet',
                  accent: ShadowTheme.riskLow,
                ),
              ];

              if (isWide) {
                return Row(
                  children: [
                    for (int i = 0; i < cards.length; i++) ...[
                      Expanded(child: cards[i]),
                      if (i < cards.length - 1) const SizedBox(width: 12),
                    ],
                  ],
                );
              }

              final cols = constraints.maxWidth >= 460 ? 2 : 1;
              final cardWidth =
                  (constraints.maxWidth - (12 * (cols - 1))) / cols;
              return Wrap(
                spacing: 12,
                runSpacing: 12,
                children: cards
                    .map((c) => SizedBox(width: cardWidth, child: c))
                    .toList(),
              );
            },
          ),

          const SizedBox(height: 26),

          // Risk Distribution Chart + Benchmark Stats
          LayoutBuilder(
            builder: (context, constraints) {
              final sideBySide = constraints.maxWidth >= 860;
              final chart = ScanActivityChart(
                highCount: highRiskCount,
                mediumCount: mediumRiskCount,
                lowCount: lowRiskCount,
                messageCount: messageScans,
                linkCount: linkScans,
                totalCount: totalScans,
              );
              final benchCard = _BenchmarkSummaryCard(
                totalRuns: benchmarkRunsCount,
                latestRun: latestBenchmark,
                onOpenLab: () => onNavigate(6),
              );

              if (sideBySide) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 6, child: chart),
                    const SizedBox(width: 14),
                    Expanded(flex: 5, child: benchCard),
                  ],
                );
              }

              return Column(
                children: [
                  chart,
                  const SizedBox(height: 14),
                  benchCard,
                ],
              );
            },
          ),

          const SizedBox(height: 26),

          // Recent Activity: Recent Scans + Recent Community Reports
          LayoutBuilder(
            builder: (context, constraints) {
              final sideBySide = constraints.maxWidth >= 860;
              final scansFeed = _RecentScansCard(
                recentScans: recentScans,
                onViewAll: () => onNavigate(5),
              );
              final reportsFeed = _RecentCommunityCard(
                recentReports: recentReports,
                onViewAll: () => onNavigate(3),
              );

              if (sideBySide) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: scansFeed),
                    const SizedBox(width: 14),
                    Expanded(child: reportsFeed),
                  ],
                );
              }

              return Column(
                children: [
                  scansFeed,
                  const SizedBox(height: 14),
                  reportsFeed,
                ],
              );
            },
          ),

          const SizedBox(height: 28),

          // Quick Access to All Features
          const SectionHeader(
            title: 'PROTECTION MODULES',
            subtitle: 'Launch any SHADOW intelligence or response tool',
          ),
          const SizedBox(height: 14),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth >= 820
                  ? 3
                  : constraints.maxWidth >= 520
                      ? 2
                      : 1;

              final items = [
                _FeatureTileData(
                  icon: Icons.radar_rounded,
                  title: 'AI Scam Scanner',
                  subtitle:
                      'Analyze SMS or WhatsApp messages via Serverpod + Gemini AI (EN / HI).',
                  badge: 'Gemini AI',
                  onTap: () => onNavigate(1),
                ),
                _FeatureTileData(
                  icon: Icons.link_rounded,
                  title: 'Link Inspector',
                  subtitle:
                      'Inspect suspicious URLs for phishing, shorteners, or deceptive domains.',
                  badge: 'Gemini AI',
                  onTap: () => onNavigate(2),
                ),
                _FeatureTileData(
                  icon: Icons.groups_rounded,
                  title: 'Community Intelligence',
                  subtitle:
                      'Browse scam categories and submit persistent PostgreSQL fraud reports.',
                  badge: '$reportsCount Reports',
                  onTap: () => onNavigate(3),
                ),
                _FeatureTileData(
                  icon: Icons.support_agent_rounded,
                  title: 'Scam Response Assistant',
                  subtitle:
                      'Step-by-step recovery actions & India 1930 cybercrime helpline.',
                  badge: 'Guidance',
                  onTap: () => onNavigate(4),
                ),
                _FeatureTileData(
                  icon: Icons.history_rounded,
                  title: 'Scan History',
                  subtitle:
                      'Review past message and link assessments saved in PostgreSQL.',
                  badge: '$totalScans Scans',
                  onTap: () => onNavigate(5),
                ),
                _FeatureTileData(
                  icon: Icons.science_rounded,
                  title: 'Testing Lab',
                  subtitle:
                      'Run isolated labeled benchmarks and inspect accuracy, precision & F1.',
                  badge: '$benchmarkRunsCount Runs',
                  onTap: () => onNavigate(6),
                ),
              ];

              final cardWidth =
                  (constraints.maxWidth - (14 * (columns - 1))) / columns;

              return Wrap(
                spacing: 14,
                runSpacing: 14,
                children: items
                    .map(
                      (item) => SizedBox(
                        width: cardWidth,
                        child: _FeatureQuickCard(data: item),
                      ),
                    )
                    .toList(),
              );
            },
          ),

          const SizedBox(height: 28),
          const Center(
            child: Text(
              'SHADOW  •  DETECT. UNDERSTAND. PREVENT.',
              style: TextStyle(
                fontSize: 11,
                color: ShadowTheme.textMuted,
                letterSpacing: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BenchmarkSummaryCard extends StatelessWidget {
  final int totalRuns;
  final BenchmarkRun? latestRun;
  final VoidCallback onOpenLab;

  const _BenchmarkSummaryCard({
    required this.totalRuns,
    required this.latestRun,
    required this.onOpenLab,
  });

  @override
  Widget build(BuildContext context) {
    return ShadowCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'BENCHMARK STATISTICS',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.4,
                        color: ShadowTheme.textSecondary,
                      ),
                    ),
                    SizedBox(height: 3),
                    Text(
                      'Actual records from PostgreSQL benchmark_run',
                      style: TextStyle(
                        fontSize: 12,
                        color: ShadowTheme.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
              TextButton(
                onPressed: onOpenLab,
                child: const Text(
                  'Open Lab',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: ShadowTheme.accentBright,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (latestRun == null)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: ShadowTheme.bgDeep,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: ShadowTheme.borderSubtle),
              ),
              child: const Text(
                'No benchmark runs recorded in PostgreSQL yet. Use Testing Lab to evaluate model accuracy.',
                style: TextStyle(
                  fontSize: 13,
                  color: ShadowTheme.textSecondary,
                  height: 1.45,
                ),
              ),
            )
          else
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  latestRun!.name,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: ShadowTheme.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '$totalRuns total run(s) • ${latestRun!.passedCases}/${latestRun!.totalCases} passed • ${latestRun!.modelUsed}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: ShadowTheme.textMuted,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: _MiniMetricBox(
                        label: 'Accuracy',
                        value:
                            '${(latestRun!.accuracy * 100).toStringAsFixed(1)}%',
                        color: ShadowTheme.riskLow,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _MiniMetricBox(
                        label: 'F1 Score',
                        value:
                            '${(latestRun!.f1Score * 100).toStringAsFixed(1)}%',
                        color: ShadowTheme.accentBright,
                      ),
                    ),
                  ],
                ),
              ],
            ),
        ],
      ),
    );
  }
}

class _MiniMetricBox extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _MiniMetricBox({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: ShadowTheme.bgDeep,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: ShadowTheme.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              color: ShadowTheme.textMuted,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w900,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

class _RecentScanRowData {
  final ScanType type;
  final String scamCategory;
  final RiskLevel riskLevel;
  final DateTime timestamp;

  const _RecentScanRowData({
    required this.type,
    required this.scamCategory,
    required this.riskLevel,
    required this.timestamp,
  });
}

class _RecentScansCard extends StatelessWidget {
  final List<_RecentScanRowData> recentScans;
  final VoidCallback onViewAll;

  const _RecentScansCard({
    required this.recentScans,
    required this.onViewAll,
  });

  @override
  Widget build(BuildContext context) {
    return ShadowCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'RECENT SCANS',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.4,
                        color: ShadowTheme.textSecondary,
                      ),
                    ),
                    SizedBox(height: 3),
                    Text(
                      'Latest assessments from scam_scan_record',
                      style: TextStyle(
                        fontSize: 12,
                        color: ShadowTheme.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
              TextButton(
                onPressed: onViewAll,
                child: const Text(
                  'View all',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: ShadowTheme.accentBright,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          if (recentScans.isEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: ShadowTheme.bgDeep,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: ShadowTheme.borderSubtle),
              ),
              child: const Text(
                'No scans recorded yet. Run a message or URL scan to see live activity.',
                style: TextStyle(
                  fontSize: 13,
                  color: ShadowTheme.textSecondary,
                  height: 1.45,
                ),
              ),
            )
          else
            Column(
              children: recentScans.map((scan) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: ShadowTheme.bgDeep,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: ShadowTheme.borderSubtle),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          scan.type.icon,
                          size: 18,
                          color: ShadowTheme.accentBright,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                scan.scamCategory,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  color: ShadowTheme.textPrimary,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '${scan.type.label} • ${formatRelativeTime(scan.timestamp)}',
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: ShadowTheme.textMuted,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        RiskBadge(level: scan.riskLevel),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
        ],
      ),
    );
  }
}

class _RecentCommunityCard extends StatelessWidget {
  final List<CommunityReportItem> recentReports;
  final VoidCallback onViewAll;

  const _RecentCommunityCard({
    required this.recentReports,
    required this.onViewAll,
  });

  @override
  Widget build(BuildContext context) {
    return ShadowCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'RECENT COMMUNITY REPORTS',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.4,
                        color: ShadowTheme.textSecondary,
                      ),
                    ),
                    SizedBox(height: 3),
                    Text(
                      'Latest submissions from community_report',
                      style: TextStyle(
                        fontSize: 12,
                        color: ShadowTheme.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
              TextButton(
                onPressed: onViewAll,
                child: const Text(
                  'View all',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: ShadowTheme.accentBright,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          if (recentReports.isEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: ShadowTheme.bgDeep,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: ShadowTheme.borderSubtle),
              ),
              child: const Text(
                'No community reports submitted yet.',
                style: TextStyle(
                  fontSize: 13,
                  color: ShadowTheme.textSecondary,
                  height: 1.45,
                ),
              ),
            )
          else
            Column(
              children: recentReports.map((report) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: ShadowTheme.bgDeep,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: ShadowTheme.borderSubtle),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.groups_rounded,
                          size: 18,
                          color: ShadowTheme.accentBright,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                report.reportTitle,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  color: ShadowTheme.textPrimary,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '${report.scamType} • ${report.platform} • ${formatRelativeTime(report.createdAt)}',
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: ShadowTheme.textMuted,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        RiskBadge(level: report.riskLevel),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
        ],
      ),
    );
  }
}

class _OverviewMetricCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final String note;
  final Color accent;

  const _OverviewMetricCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.note,
    required this.accent,
  });

  @override
  Widget build(BuildContext context) {
    return ShadowCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, size: 18, color: accent),
              ),
              const Spacer(),
              Text(
                value,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                  color: accent,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: ShadowTheme.textPrimary,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            note,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 11.5,
              color: ShadowTheme.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}

class _FeatureTileData {
  final IconData icon;
  final String title;
  final String subtitle;
  final String badge;
  final VoidCallback onTap;

  const _FeatureTileData({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.badge,
    required this.onTap,
  });
}

class _FeatureQuickCard extends StatelessWidget {
  final _FeatureTileData data;

  const _FeatureQuickCard({required this.data});

  @override
  Widget build(BuildContext context) {
    return ShadowCard(
      onTap: data.onTap,
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: ShadowTheme.accentPrimary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  data.icon,
                  color: ShadowTheme.accentBright,
                  size: 22,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: ShadowTheme.bgDeep,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: ShadowTheme.borderSubtle),
                ),
                child: Text(
                  data.badge,
                  style: const TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w600,
                    color: ShadowTheme.textSecondary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            data.title,
            style: const TextStyle(
              fontSize: 15.5,
              fontWeight: FontWeight.w700,
              color: ShadowTheme.textPrimary,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            data.subtitle,
            style: const TextStyle(
              fontSize: 12.5,
              color: ShadowTheme.textSecondary,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 14),
          const Row(
            children: [
              Text(
                'Open module',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: ShadowTheme.accentBright,
                ),
              ),
              SizedBox(width: 4),
              Icon(
                Icons.arrow_forward_rounded,
                size: 15,
                color: ShadowTheme.accentBright,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
