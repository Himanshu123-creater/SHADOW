import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../data/response_assistant_data.dart';
import '../services/shadow_api_service.dart';
import '../theme/shadow_theme.dart';
import '../utils/external_link_launcher.dart';
import '../widgets/shadow_widgets.dart';

class ResponseAssistantScreen extends StatefulWidget {
  final ShadowApiService service;

  const ResponseAssistantScreen({super.key, required this.service});

  @override
  State<ResponseAssistantScreen> createState() =>
      _ResponseAssistantScreenState();
}

class _ResponseAssistantScreenState extends State<ResponseAssistantScreen> {
  int _selectedScenario = 0;
  final Set<String> _checkedEvidence = {};
  final Map<String, Set<String>> _checkedPlaybookSteps = {};

  String get _lang => widget.service.preferredLanguage;

  String _t(String en, String hi) => _lang == 'hi' ? hi : en;

  Set<String> _scenarioCheckedSet(String scenarioId) =>
      _checkedPlaybookSteps.putIfAbsent(scenarioId, () => <String>{});

  void _toggleEvidence(String id) {
    setState(() {
      if (_checkedEvidence.contains(id)) {
        _checkedEvidence.remove(id);
      } else {
        _checkedEvidence.add(id);
      }
    });
  }

  void _togglePlaybookStep(String scenarioId, String stepKey) {
    setState(() {
      final set = _scenarioCheckedSet(scenarioId);
      if (set.contains(stepKey)) {
        set.remove(stepKey);
      } else {
        set.add(stepKey);
      }
    });
  }

  void _copyValue(String text) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _t('Copied "$text" to clipboard', '"$text" क्लिपबोर्ड पर कॉपी हो गया'),
        ),
      ),
    );
  }

  void _launchOrCopy(String target, String fallbackCopy) {
    final launched = launchExternalTarget(target);
    if (!launched) {
      _copyValue(fallbackCopy);
    }
  }

  @override
  Widget build(BuildContext context) {
    final scenario = ResponseAssistantData.scenarios[_selectedScenario];
    final evidenceItems = ResponseAssistantData.evidenceItems;
    final evidenceProgress = evidenceItems.isEmpty
        ? 0.0
        : _checkedEvidence.length / evidenceItems.length;

    final playbookSections = <(String, IconData, Color, List<LocalizedText>)>[
      (
        _t('1. Immediate Emergency Actions', '1. तत्काल आपातकालीन कार्रवाई'),
        Icons.emergency_rounded,
        ShadowTheme.riskHigh,
        scenario.immediateEmergency,
      ),
      (
        _t('2. Account Protection Steps', '2. खाता सुरक्षा कदम'),
        Icons.lock_outline_rounded,
        ShadowTheme.accentBright,
        scenario.accountProtection,
      ),
      (
        _t('3. Evidence Preservation', '3. साक्ष्य सुरक्षित करना'),
        Icons.folder_copy_outlined,
        ShadowTheme.riskMedium,
        scenario.evidencePreservation,
      ),
      (
        _t('4. Official Reporting Instructions', '4. आधिकारिक रिपोर्टिंग निर्देश'),
        Icons.gavel_rounded,
        ShadowTheme.accentPrimary,
        scenario.officialReporting,
      ),
      (
        _t('5. Long-Term Security Recommendations', '5. दीर्घकालिक सुरक्षा सुझाव'),
        Icons.verified_user_outlined,
        ShadowTheme.riskLow,
        scenario.longTermSecurity,
      ),
    ];

    int totalPlaybookSteps = 0;
    for (final sec in playbookSections) {
      totalPlaybookSteps += sec.$4.length;
    }
    final checkedSet = _scenarioCheckedSet(scenario.id);
    final playbookProgress = totalPlaybookSteps == 0
        ? 0.0
        : checkedSet.length / totalPlaybookSteps;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header + Language Toggle
          Wrap(
            spacing: 12,
            runSpacing: 10,
            crossAxisAlignment: WrapCrossAlignment.center,
            alignment: WrapAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _t('Scam Response Assistant', 'स्कैम रिस्पॉन्स असिस्टेंट'),
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      color: ShadowTheme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    _t(
                      'Interactive bilingual scam triage, India emergency reporting, and personalized recovery playbooks.',
                      'इंटरैक्टिव द्विभाषी स्कैम सहायता, भारत आपातकालीन रिपोर्टिंग और व्यक्तिगत रिकवरी प्लेबुक।',
                    ),
                    style: const TextStyle(
                      fontSize: 13.5,
                      color: ShadowTheme.textSecondary,
                      height: 1.45,
                    ),
                  ),
                ],
              ),
              Wrap(
                spacing: 8,
                children: [
                  ChoiceChip(
                    label: const Text('English'),
                    selected: _lang == 'en',
                    onSelected: (_) => widget.service.setPreferredLanguage('en'),
                  ),
                  ChoiceChip(
                    label: const Text('हिन्दी (Hindi)'),
                    selected: _lang == 'hi',
                    onSelected: (_) => widget.service.setPreferredLanguage('hi'),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 20),

          // PHASE 3: Emergency Actions Card
          ShadowCard(
            glow: true,
            borderColor: ShadowTheme.riskHigh.withValues(alpha: 0.55),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                ShadowTheme.riskHigh.withValues(alpha: 0.16),
                ShadowTheme.bgCard,
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.emergency_rounded,
                      color: ShadowTheme.riskHigh,
                      size: 22,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        _t(
                          'INDIA EMERGENCY FRAUD & SAFETY ACTIONS',
                          'भारत आपातकालीन धोखाधड़ी एवं सुरक्षा कार्रवाई',
                        ),
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.1,
                          color: ShadowTheme.riskHigh,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  _t(
                    'Financial Fraud: Contact your bank immediately using official details on your card/app to freeze account/card/UPI, preserve transaction IDs, and call 1930.',
                    'वित्तीय धोखाधड़ी: खाता/कार्ड/UPI फ्रीज़ करने के लिए तुरंत बैंक के आधिकारिक नंबर पर कॉल करें, ट्रांज़ैक्शन विवरण सुरक्षित रखें और 1930 पर कॉल करें।',
                  ),
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: ShadowTheme.textSecondary,
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 14),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final cols = constraints.maxWidth >= 680 ? 2 : 1;
                    final tileWidth =
                        (constraints.maxWidth - (12 * (cols - 1))) / cols;

                    final tiles = [
                      _EmergencyActionTile(
                        badge: _t('FINANCIAL FRAUD', 'वित्तीय धोखाधड़ी'),
                        title: '1930',
                        subtitle: _t(
                          'National Cyber Crime Helpline — Report financial fraud immediately',
                          'राष्ट्रीय साइबर अपराध हेल्पलाइन — वित्तीय धोखाधड़ी की तुरंत रिपोर्ट करें',
                        ),
                        actionLabel: _t('Call', 'कॉल'),
                        actionIcon: Icons.call_rounded,
                        onPrimaryAction: () => _launchOrCopy('tel:1930', '1930'),
                        onCopy: () => _copyValue('1930'),
                      ),
                      _EmergencyActionTile(
                        badge: _t('OFFICIAL PORTAL', 'आधिकारिक पोर्टल'),
                        title: 'cybercrime.gov.in',
                        subtitle: _t(
                          'National Cyber Crime Reporting Portal (Online Complaint)',
                          'राष्ट्रीय साइबर अपराध रिपोर्टिंग पोर्टल (ऑनलाइन शिकायत)',
                        ),
                        actionLabel: _t('Open', 'खोलें'),
                        actionIcon: Icons.open_in_new_rounded,
                        onPrimaryAction: () => _launchOrCopy(
                          'https://cybercrime.gov.in',
                          'https://cybercrime.gov.in',
                        ),
                        onCopy: () => _copyValue('https://cybercrime.gov.in'),
                      ),
                      _EmergencyActionTile(
                        badge: _t('PHYSICAL DANGER', 'तत्काल खतरा'),
                        title: '112',
                        subtitle: _t(
                          'National Emergency Response Number for immediate physical danger',
                          'तत्काल शारीरिक खतरे के लिए राष्ट्रीय आपातकालीन नंबर',
                        ),
                        actionLabel: _t('Call', 'कॉल'),
                        actionIcon: Icons.call_rounded,
                        onPrimaryAction: () => _launchOrCopy('tel:112', '112'),
                        onCopy: () => _copyValue('112'),
                      ),
                      _EmergencyActionTile(
                        badge: _t('SUSPICIOUS CALLS / SMS', 'संदिग्ध कॉल / SMS'),
                        title: 'sancharsaathi.gov.in',
                        subtitle: _t(
                          'Chakshu — Report suspected fraud calls, SMS & WhatsApp',
                          'चक्षु — संदिग्ध धोखाधड़ी कॉल, SMS और WhatsApp रिपोर्ट करें',
                        ),
                        actionLabel: _t('Open', 'खोलें'),
                        actionIcon: Icons.open_in_new_rounded,
                        onPrimaryAction: () => _launchOrCopy(
                          'https://sancharsaathi.gov.in',
                          'https://sancharsaathi.gov.in',
                        ),
                        onCopy: () =>
                            _copyValue('https://sancharsaathi.gov.in'),
                      ),
                    ];

                    return Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: tiles
                          .map((t) => SizedBox(width: tileWidth, child: t))
                          .toList(),
                    );
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // PHASE 2: Smart Scam Triage (8 Scenarios)
          SectionHeader(
            title: _t('WHAT HAPPENED? (SMART TRIAGE)', 'क्या हुआ? (स्मार्ट ट्रायएज)'),
            subtitle: _t(
              'Select the scenario that best matches your situation',
              'अपनी स्थिति से मेल खाने वाला विकल्प चुनें',
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: List.generate(ResponseAssistantData.scenarios.length, (i) {
              final s = ResponseAssistantData.scenarios[i];
              final selected = i == _selectedScenario;
              return ChoiceChip(
                selected: selected,
                avatar: Icon(
                  s.icon,
                  size: 17,
                  color: selected
                      ? ShadowTheme.accentBright
                      : ShadowTheme.textSecondary,
                ),
                label: Text(s.title.get(_lang)),
                selectedColor:
                    ShadowTheme.accentPrimary.withValues(alpha: 0.22),
                backgroundColor: ShadowTheme.bgCard,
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
                onSelected: (_) => setState(() => _selectedScenario = i),
              );
            }),
          ),

          const SizedBox(height: 14),
          ShadowCard(
            borderColor: ShadowTheme.borderAccent,
            gradient: ShadowTheme.heroGradient,
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.bolt_rounded,
                  color: ShadowTheme.accentBright,
                  size: 22,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${_t('Priority Action', 'प्राथमिकता कार्रवाई')}: ${scenario.title.get(_lang)}',
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                          color: ShadowTheme.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        scenario.priorityAlert.get(_lang),
                        style: const TextStyle(
                          fontSize: 13.5,
                          color: ShadowTheme.textSecondary,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 26),

          // PHASE 5: Personalized Recovery Playbook
          SectionHeader(
            title: _t(
              'PERSONALIZED RECOVERY PLAYBOOK',
              'व्यक्तिगत रिकवरी प्लेबुक',
            ),
            subtitle: _t(
              'Track your recovery progress (${checkedSet.length}/$totalPlaybookSteps completed)',
              'अपनी रिकवरी प्रगति ट्रैक करें (${checkedSet.length}/$totalPlaybookSteps पूर्ण)',
            ),
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: playbookProgress,
              minHeight: 7,
              backgroundColor: ShadowTheme.bgDeep,
              valueColor: const AlwaysStoppedAnimation<Color>(
                ShadowTheme.accentBright,
              ),
            ),
          ),
          const SizedBox(height: 14),
          Column(
            children: playbookSections.map((section) {
              final secTitle = section.$1;
              final secIcon = section.$2;
              final secColor = section.$3;
              final steps = section.$4;

              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: ShadowCard(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(secIcon, size: 18, color: secColor),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              secTitle,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                                color: secColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      ...List.generate(steps.length, (idx) {
                        final stepKey = '$secTitle-$idx';
                        final isDone = checkedSet.contains(stepKey);
                        return InkWell(
                          onTap: () =>
                              _togglePlaybookStep(scenario.id, stepKey),
                          borderRadius: BorderRadius.circular(10),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 6),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(
                                  isDone
                                      ? Icons.check_box_rounded
                                      : Icons.check_box_outline_blank_rounded,
                                  size: 20,
                                  color: isDone
                                      ? ShadowTheme.riskLow
                                      : ShadowTheme.textMuted,
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    steps[idx].get(_lang),
                                    style: TextStyle(
                                      fontSize: 13.5,
                                      height: 1.45,
                                      decoration: isDone
                                          ? TextDecoration.lineThrough
                                          : null,
                                      color: isDone
                                          ? ShadowTheme.textMuted
                                          : ShadowTheme.textSecondary,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),

          const SizedBox(height: 20),

          // PHASE 4: Interactive Evidence Checklist
          SectionHeader(
            title: _t('EVIDENCE CHECKLIST', 'साक्ष्य चेकलिस्ट'),
            subtitle: _t(
              'Gather these details before calling 1930 or filing on cybercrime.gov.in (${_checkedEvidence.length}/${evidenceItems.length})',
              '1930 पर कॉल करने या cybercrime.gov.in पर शिकायत से पहले ये विवरण एकत्र करें (${_checkedEvidence.length}/${evidenceItems.length})',
            ),
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: evidenceProgress,
              minHeight: 7,
              backgroundColor: ShadowTheme.bgDeep,
              valueColor:
                  const AlwaysStoppedAnimation<Color>(ShadowTheme.riskLow),
            ),
          ),
          const SizedBox(height: 12),
          ShadowCard(
            padding: const EdgeInsets.all(14),
            child: Column(
              children: evidenceItems.map((item) {
                final checked = _checkedEvidence.contains(item.id);
                return CheckboxListTile(
                  value: checked,
                  onChanged: (_) => _toggleEvidence(item.id),
                  activeColor: ShadowTheme.riskLow,
                  checkColor: ShadowTheme.bgDeep,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 4),
                  controlAffinity: ListTileControlAffinity.leading,
                  title: Text(
                    item.label.get(_lang),
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      color: checked
                          ? ShadowTheme.textMuted
                          : ShadowTheme.textPrimary,
                      decoration: checked ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  subtitle: Text(
                    item.hint.get(_lang),
                    style: const TextStyle(
                      fontSize: 12,
                      color: ShadowTheme.textMuted,
                    ),
                  ),
                );
              }).toList(),
            ),
          ),

          const SizedBox(height: 20),

          // PHASE 6: Safety & Privacy Notice
          ShadowCard(
            borderColor: ShadowTheme.borderAccent,
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.privacy_tip_outlined,
                  color: ShadowTheme.accentBright,
                  size: 20,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _t('Safety & Privacy Advisory', 'सुरक्षा एवं गोपनीयता सूचना'),
                        style: const TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w800,
                          color: ShadowTheme.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        _t(
                          'SHADOW provides guidance only and cannot guarantee recovery of lost money. '
                          'Never enter or share your OTP, UPI PIN, netbanking password, CVV, or full card number with anyone—including this app.',
                          'SHADOW केवल मार्गदर्शन प्रदान करता है और खोए हुए पैसे की वापसी की गारंटी नहीं दे सकता। '
                          'कभी भी अपना OTP, UPI PIN, नेटबैंकिंग पासवर्ड, CVV या पूरा कार्ड नंबर किसी के साथ साझा न करें—इस ऐप में भी नहीं।',
                        ),
                        style: const TextStyle(
                          fontSize: 12.5,
                          color: ShadowTheme.textSecondary,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EmergencyActionTile extends StatelessWidget {
  final String badge;
  final String title;
  final String subtitle;
  final String actionLabel;
  final IconData actionIcon;
  final VoidCallback onPrimaryAction;
  final VoidCallback onCopy;

  const _EmergencyActionTile({
    required this.badge,
    required this.title,
    required this.subtitle,
    required this.actionLabel,
    required this.actionIcon,
    required this.onPrimaryAction,
    required this.onCopy,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: ShadowTheme.bgDeep,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: ShadowTheme.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            badge,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.1,
              color: ShadowTheme.riskHigh,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w900,
              color: ShadowTheme.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 12,
              color: ShadowTheme.textSecondary,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              OutlinedButton.icon(
                onPressed: onPrimaryAction,
                style: OutlinedButton.styleFrom(
                  foregroundColor: ShadowTheme.accentBright,
                  side: const BorderSide(color: ShadowTheme.borderAccent),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                ),
                icon: Icon(actionIcon, size: 15),
                label: Text(actionLabel, style: const TextStyle(fontSize: 12)),
              ),
              IconButton(
                tooltip: 'Copy $title',
                onPressed: onCopy,
                icon: const Icon(
                  Icons.copy_rounded,
                  size: 17,
                  color: ShadowTheme.textSecondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
