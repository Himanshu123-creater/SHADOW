import 'package:material_ui/material_ui.dart';
import '../models/shadow_models.dart';
import '../services/shadow_api_service.dart';
import '../theme/shadow_theme.dart';
import '../widgets/shadow_widgets.dart';

class ScanHistoryScreen extends StatefulWidget {
  final ShadowApiService service;

  const ScanHistoryScreen({super.key, required this.service});

  @override
  State<ScanHistoryScreen> createState() => _ScanHistoryScreenState();
}

class _ScanHistoryScreenState extends State<ScanHistoryScreen> {
  ScanType? _typeFilter;

  void _showScanDetails(ScanResult item) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: ShadowTheme.bgSurface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (ctx) {
        return DraggableScrollableSheet(
          initialChildSize: 0.72,
          minChildSize: 0.45,
          maxChildSize: 0.92,
          expand: false,
          builder: (_, scrollController) {
            return SingleChildScrollView(
              controller: scrollController,
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        item.type.icon,
                        color: ShadowTheme.accentBright,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        item.type.label,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: ShadowTheme.textPrimary,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        formatRelativeTime(item.timestamp),
                        style: const TextStyle(
                          fontSize: 12,
                          color: ShadowTheme.textMuted,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: ShadowTheme.bgDeep,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: ShadowTheme.borderSubtle),
                    ),
                    child: Text(
                      item.input,
                      style: const TextStyle(
                        fontSize: 13.5,
                        color: ShadowTheme.textPrimary,
                        height: 1.45,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  RiskAssessmentCard(result: item),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Future<void> _clearHistory() async {
    try {
      await widget.service.clearHistory();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Cleared scan history in PostgreSQL.')),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not clear history: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final allHistory = widget.service.history;
    final filtered = _typeFilter == null
        ? allHistory
        : allHistory.where((item) => item.type == _typeFilter).toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 12,
            runSpacing: 12,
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
                        'Scan History',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w900,
                          color: ShadowTheme.textPrimary,
                        ),
                      ),
                      DemoModeBadge(customText: 'POSTGRESQL STORAGE'),
                    ],
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Previous message and link analyses saved in PostgreSQL via Serverpod.',
                    style: TextStyle(
                      fontSize: 13.5,
                      color: ShadowTheme.textSecondary,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
              Wrap(
                spacing: 8,
                children: [
                  OutlinedButton.icon(
                    onPressed: widget.service.isHistoryLoading
                        ? null
                        : () => widget.service.loadHistory(),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: ShadowTheme.accentBright,
                      side: const BorderSide(color: ShadowTheme.borderAccent),
                    ),
                    icon: const Icon(Icons.refresh_rounded, size: 17),
                    label: const Text('Refresh'),
                  ),
                  if (allHistory.isNotEmpty)
                    OutlinedButton.icon(
                      onPressed: _clearHistory,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: ShadowTheme.textSecondary,
                        side: const BorderSide(color: ShadowTheme.borderSubtle),
                      ),
                      icon: const Icon(Icons.cleaning_services_outlined,
                          size: 17),
                      label: const Text('Clear All'),
                    ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 18),

          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _FilterChipItem(
                label: 'All (${allHistory.length})',
                selected: _typeFilter == null,
                onTap: () => setState(() => _typeFilter = null),
              ),
              _FilterChipItem(
                label: 'Messages',
                selected: _typeFilter == ScanType.message,
                onTap: () => setState(() => _typeFilter = ScanType.message),
              ),
              _FilterChipItem(
                label: 'Links',
                selected: _typeFilter == ScanType.link,
                onTap: () => setState(() => _typeFilter = ScanType.link),
              ),
            ],
          ),

          const SizedBox(height: 18),

          if (widget.service.isHistoryLoading && allHistory.isEmpty)
            const ShadowCard(
              child: Center(
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: Column(
                    children: [
                      CircularProgressIndicator(),
                      SizedBox(height: 12),
                      Text(
                        'Loading scan history from PostgreSQL...',
                        style: TextStyle(color: ShadowTheme.textSecondary),
                      ),
                    ],
                  ),
                ),
              ),
            )
          else if (widget.service.historyError != null && allHistory.isEmpty)
            ErrorBannerCard(
              message: widget.service.historyError!,
              onRetry: () => widget.service.loadHistory(),
            )
          else if (filtered.isEmpty)
            const ShadowCard(
              child: Center(
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: Text(
                    'No scan records saved yet. Analyze a message or link to see it here.',
                    style: TextStyle(color: ShadowTheme.textSecondary),
                  ),
                ),
              ),
            )
          else
            Column(
              children: filtered.map((item) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: ShadowCard(
                    onTap: () => _showScanDetails(item),
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: ShadowTheme.bgDeep,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: ShadowTheme.borderSubtle,
                                ),
                              ),
                              child: Icon(
                                item.type.icon,
                                size: 18,
                                color: ShadowTheme.accentBright,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.scamCategory,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w700,
                                      color: ShadowTheme.textPrimary,
                                    ),
                                  ),
                                  Text(
                                    '${item.type.label} • ${formatRelativeTime(item.timestamp)}',
                                    style: const TextStyle(
                                      fontSize: 11.5,
                                      color: ShadowTheme.textMuted,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            RiskBadge(level: item.riskLevel),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          item.input,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 13.5,
                            color: ShadowTheme.textSecondary,
                            height: 1.45,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                '${item.indicators.length} indicator(s) • ${item.language == 'hi' ? 'हिन्दी' : 'English'}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 11.5,
                                  color: ShadowTheme.textMuted,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Text(
                              'Tap to inspect',
                              style: TextStyle(
                                fontSize: 11.5,
                                color: ShadowTheme.accentBright,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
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

class _FilterChipItem extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _FilterChipItem({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return FilterChip(
      selected: selected,
      label: Text(label),
      selectedColor: ShadowTheme.accentPrimary.withValues(alpha: 0.22),
      backgroundColor: ShadowTheme.bgCard,
      checkmarkColor: ShadowTheme.accentBright,
      side: BorderSide(
        color: selected ? ShadowTheme.accentPrimary : ShadowTheme.borderSubtle,
      ),
      labelStyle: TextStyle(
        fontSize: 12.5,
        fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
        color:
            selected ? ShadowTheme.accentBright : ShadowTheme.textSecondary,
      ),
      onSelected: (_) => onTap(),
    );
  }
}
