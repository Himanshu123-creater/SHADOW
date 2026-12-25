import 'package:material_ui/material_ui.dart';
import '../models/shadow_models.dart';
import '../services/shadow_api_service.dart';
import '../theme/shadow_theme.dart';
import '../widgets/shadow_widgets.dart';

class CommunityScreen extends StatefulWidget {
  final ShadowApiService service;

  const CommunityScreen({super.key, required this.service});

  @override
  State<CommunityScreen> createState() => _CommunityScreenState();
}

class _CommunityScreenState extends State<CommunityScreen> {
  String _selectedCategory = 'All';

  static const List<String> _categories = [
    'All',
    'UPI / Payment',
    'Banking / KYC',
    'Phishing Link',
    'Job / Task Scam',
    'Impersonation',
  ];

  void _openReportDialog() {
    final titleCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    final contentCtrl = TextEditingController();
    String category = 'UPI / Payment';
    String platform = 'WhatsApp';
    String language = widget.service.preferredLanguage;
    RiskLevel riskLevel = RiskLevel.high;
    bool isSubmitting = false;

    showDialog<void>(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setModalState) {
            return AlertDialog(
              backgroundColor: ShadowTheme.bgSurface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: const BorderSide(color: ShadowTheme.borderAccent),
              ),
              title: const Text(
                'Submit Community Scam Report',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: ShadowTheme.textPrimary,
                ),
              ),
              content: SizedBox(
                width: 480,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Reports are validated on the Serverpod backend and persisted to PostgreSQL.',
                        style: TextStyle(
                          fontSize: 12,
                          color: ShadowTheme.textMuted,
                        ),
                      ),
                      const SizedBox(height: 14),
                      TextField(
                        controller: titleCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Report Title',
                          hintText: 'e.g., Fake courier KYC link on SMS',
                        ),
                      ),
                      const SizedBox(height: 12),
                      DropdownButtonFormField<String>(
                        initialValue: category,
                        dropdownColor: ShadowTheme.bgCard,
                        decoration: const InputDecoration(
                          labelText: 'Scam Category',
                        ),
                        items: _categories
                            .where((c) => c != 'All')
                            .map((c) => DropdownMenuItem(
                                  value: c,
                                  child: Text(c),
                                ))
                            .toList(),
                        onChanged: (v) {
                          if (v != null) setModalState(() => category = v);
                        },
                      ),
                      const SizedBox(height: 12),
                      DropdownButtonFormField<String>(
                        initialValue: platform,
                        dropdownColor: ShadowTheme.bgCard,
                        decoration: const InputDecoration(
                          labelText: 'Platform / Channel',
                        ),
                        items: const [
                          'WhatsApp',
                          'SMS',
                          'Phone Call',
                          'Telegram / Social',
                          'Email',
                        ]
                            .map((ch) => DropdownMenuItem(
                                  value: ch,
                                  child: Text(ch),
                                ))
                            .toList(),
                        onChanged: (v) {
                          if (v != null) setModalState(() => platform = v);
                        },
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: DropdownButtonFormField<RiskLevel>(
                              initialValue: riskLevel,
                              dropdownColor: ShadowTheme.bgCard,
                              decoration: const InputDecoration(
                                labelText: 'Risk Level',
                              ),
                              items: RiskLevel.values
                                  .map((lvl) => DropdownMenuItem(
                                        value: lvl,
                                        child: Text(lvl.label),
                                      ))
                                  .toList(),
                              onChanged: (v) {
                                if (v != null) {
                                  setModalState(() => riskLevel = v);
                                }
                              },
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: DropdownButtonFormField<String>(
                              initialValue: language,
                              dropdownColor: ShadowTheme.bgCard,
                              decoration: const InputDecoration(
                                labelText: 'Language',
                              ),
                              items: const [
                                DropdownMenuItem(
                                  value: 'en',
                                  child: Text('English'),
                                ),
                                DropdownMenuItem(
                                  value: 'hi',
                                  child: Text('हिन्दी'),
                                ),
                              ],
                              onChanged: (v) {
                                if (v != null) {
                                  setModalState(() => language = v);
                                }
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: descCtrl,
                        maxLines: 3,
                        decoration: const InputDecoration(
                          labelText: 'Description',
                          hintText:
                              'Describe the scam pattern without sharing personal data...',
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: contentCtrl,
                        maxLines: 2,
                        decoration: const InputDecoration(
                          labelText: 'Suspicious Content / URL (Optional)',
                          hintText: 'Redacted SMS text or suspicious domain...',
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed:
                      isSubmitting ? null : () => Navigator.of(ctx).pop(),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: isSubmitting
                      ? null
                      : () async {
                          if (titleCtrl.text.trim().isEmpty ||
                              descCtrl.text.trim().isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Please enter both a title and description.',
                                ),
                              ),
                            );
                            return;
                          }
                          setModalState(() => isSubmitting = true);
                          try {
                            await widget.service.submitCommunityReport(
                              reportTitle: titleCtrl.text,
                              scamType: category,
                              description: descCtrl.text,
                              suspiciousContent: contentCtrl.text.trim().isEmpty
                                  ? null
                                  : contentCtrl.text,
                              platform: platform,
                              language: language,
                              riskLevel: riskLevel,
                            );
                            if (ctx.mounted) Navigator.of(ctx).pop();
                            if (!mounted) return;
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Community report saved to PostgreSQL.',
                                ),
                              ),
                            );
                          } catch (e) {
                            setModalState(() => isSubmitting = false);
                            if (!mounted) return;
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Failed to submit report: $e'),
                              ),
                            );
                          }
                        },
                  child: isSubmitting
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text('Submit Report'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final service = widget.service;
    final allReports = service.reports;
    final stats = service.communityStats;
    final filtered = _selectedCategory == 'All'
        ? allReports
        : allReports.where((r) => r.scamType == _selectedCategory).toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ShadowCard(
            glow: true,
            gradient: ShadowTheme.heroGradient,
            borderColor: ShadowTheme.borderAccent,
            padding: const EdgeInsets.all(22),
            child: Wrap(
              spacing: 16,
              runSpacing: 14,
              crossAxisAlignment: WrapCrossAlignment.center,
              alignment: WrapAlignment.spaceBetween,
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 12,
                      runSpacing: 8,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          'Community Intelligence',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w900,
                            color: ShadowTheme.textPrimary,
                          ),
                        ),
                        DemoModeBadge(customText: 'POSTGRESQL • LIVE REPORTS'),
                      ],
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Browse verified community-submitted scam patterns stored in PostgreSQL,\n'
                      'or report a suspicious fraud attempt to help warn others.',
                      style: TextStyle(
                        fontSize: 13.5,
                        color: ShadowTheme.textSecondary,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
                Wrap(
                  spacing: 10,
                  runSpacing: 8,
                  children: [
                    OutlinedButton.icon(
                      onPressed: service.isCommunityLoading
                          ? null
                          : () => service.loadCommunityReports(),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: ShadowTheme.accentBright,
                        side: const BorderSide(color: ShadowTheme.borderAccent),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 13,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      icon: const Icon(Icons.refresh_rounded, size: 18),
                      label: const Text('Refresh'),
                    ),
                    ElevatedButton.icon(
                      onPressed: _openReportDialog,
                      icon: const Icon(Icons.add_alert_rounded, size: 18),
                      label: const Text('Report Scam'),
                    ),
                  ],
                ),
              ],
            ),
          ),

          if (stats != null) ...[
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 10,
              children: [
                _TagPill(
                  label: 'Total Reports: ${stats.totalReports}',
                  highlight: true,
                ),
                _TagPill(label: 'High Risk: ${stats.highRiskReports}'),
                _TagPill(label: 'Top Category: ${stats.topCategory}'),
              ],
            ),
          ],

          const SizedBox(height: 18),

          // Categories
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: _categories.map((cat) {
                final selected = cat == _selectedCategory;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    selected: selected,
                    label: Text(cat),
                    selectedColor:
                        ShadowTheme.accentPrimary.withValues(alpha: 0.22),
                    backgroundColor: ShadowTheme.bgCard,
                    checkmarkColor: ShadowTheme.accentBright,
                    side: BorderSide(
                      color: selected
                          ? ShadowTheme.accentPrimary
                          : ShadowTheme.borderSubtle,
                    ),
                    labelStyle: TextStyle(
                      fontSize: 12.5,
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                      color: selected
                          ? ShadowTheme.accentBright
                          : ShadowTheme.textSecondary,
                    ),
                    onSelected: (_) {
                      setState(() => _selectedCategory = cat);
                    },
                  ),
                );
              }).toList(),
            ),
          ),

          const SizedBox(height: 18),

          if (service.isCommunityLoading && allReports.isEmpty)
            const ShadowCard(
              child: Center(
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: Column(
                    children: [
                      CircularProgressIndicator(),
                      SizedBox(height: 12),
                      Text(
                        'Loading community reports from PostgreSQL...',
                        style: TextStyle(color: ShadowTheme.textSecondary),
                      ),
                    ],
                  ),
                ),
              ),
            )
          else if (service.communityError != null && allReports.isEmpty)
            ErrorBannerCard(
              message: service.communityError!,
              onRetry: () => service.loadCommunityReports(),
            )
          else if (filtered.isEmpty)
            const ShadowCard(
              child: Center(
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: Text(
                    'No community reports in this category yet. Click "Report Scam" to submit one.',
                    style: TextStyle(color: ShadowTheme.textSecondary),
                  ),
                ),
              ),
            )
          else
            Column(
              children: filtered.map((report) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: ShadowCard(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            RiskBadge(level: report.riskLevel),
                            _TagPill(label: report.scamType),
                            _TagPill(label: report.platform),
                            _TagPill(
                              label: report.language == 'hi' ? 'हिन्दी' : 'EN',
                            ),
                            _TagPill(
                              label: report.status,
                              highlight: true,
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          report.reportTitle,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: ShadowTheme.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          report.description,
                          style: const TextStyle(
                            fontSize: 13.5,
                            color: ShadowTheme.textSecondary,
                            height: 1.5,
                          ),
                        ),
                        if (report.suspiciousContent != null &&
                            report.suspiciousContent!.isNotEmpty) ...[
                          const SizedBox(height: 10),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: ShadowTheme.bgDeep,
                              borderRadius: BorderRadius.circular(10),
                              border:
                                  Border.all(color: ShadowTheme.borderSubtle),
                            ),
                            child: Text(
                              report.suspiciousContent!,
                              style: const TextStyle(
                                fontSize: 12.5,
                                color: ShadowTheme.textMuted,
                              ),
                            ),
                          ),
                        ],
                        const SizedBox(height: 10),
                        Text(
                          'Reported ${formatRelativeTime(report.createdAt)} • PostgreSQL Record #${report.id ?? '-'}',
                          style: const TextStyle(
                            fontSize: 11.5,
                            color: ShadowTheme.textMuted,
                          ),
                        ),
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

class _TagPill extends StatelessWidget {
  final String label;
  final bool highlight;

  const _TagPill({required this.label, this.highlight = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: highlight
            ? ShadowTheme.accentPrimary.withValues(alpha: 0.14)
            : ShadowTheme.bgDeep,
        borderRadius: BorderRadius.circular(7),
        border: Border.all(
          color: highlight
              ? ShadowTheme.accentPrimary.withValues(alpha: 0.45)
              : ShadowTheme.borderSubtle,
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: highlight
              ? ShadowTheme.accentBright
              : ShadowTheme.textSecondary,
        ),
      ),
    );
  }
}
