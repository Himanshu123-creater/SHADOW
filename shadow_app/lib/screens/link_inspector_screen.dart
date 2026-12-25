import 'package:material_ui/material_ui.dart';
import '../models/shadow_models.dart';
import '../services/shadow_api_service.dart';
import '../theme/shadow_theme.dart';
import '../widgets/shadow_widgets.dart';

class LinkInspectorScreen extends StatefulWidget {
  final ShadowApiService service;

  const LinkInspectorScreen({super.key, required this.service});

  @override
  State<LinkInspectorScreen> createState() => _LinkInspectorScreenState();
}

class _LinkInspectorScreenState extends State<LinkInspectorScreen> {
  final TextEditingController _urlController = TextEditingController();
  ScanResult? _result;
  String? _errorMessage;
  bool _isInspecting = false;

  static const List<Map<String, String>> _sampleLinks = [
    {
      'label': 'Phishing KYC URL',
      'url': 'http://sbi-kyc.verify-login-alert.xyz/update',
    },
    {
      'label': 'Raw IP URL',
      'url': 'http://192.168.1.45/bank/login.php',
    },
    {
      'label': 'Shortened Reward Link',
      'url': 'https://bit.ly/3xClaimReward-UPI',
    },
    {
      'label': 'Official Portal',
      'url': 'https://cybercrime.gov.in',
    },
  ];

  @override
  void dispose() {
    _urlController.dispose();
    super.dispose();
  }

  Future<void> _inspect() async {
    final raw = _urlController.text.trim();
    if (raw.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter a URL or domain to inspect.')),
      );
      return;
    }

    setState(() {
      _isInspecting = true;
      _errorMessage = null;
    });

    try {
      final res = await widget.service.analyzeInput(
        inputText: raw,
        scanType: ScanType.link,
      );
      if (!mounted) return;
      setState(() {
        _result = res;
        _isInspecting = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage = e.toString();
        _isInspecting = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final parsedUri = _parseDisplayUri(_urlController.text.trim());
    final lang = widget.service.preferredLanguage;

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
                'Link Inspector',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                  color: ShadowTheme.textPrimary,
                ),
              ),
              DemoModeBadge(customText: 'GEMINI AI • SERVERPOD'),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            'Inspect suspicious URLs without opening them. Server-side Gemini AI evaluates domain '
            'structure, impersonation cues, and phishing indicators, saving results to PostgreSQL.',
            style: TextStyle(
              fontSize: 13.5,
              color: ShadowTheme.textSecondary,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 20),

          ShadowCard(
            glow: true,
            gradient: ShadowTheme.heroGradient,
            borderColor: ShadowTheme.borderAccent,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 10,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  alignment: WrapAlignment.spaceBetween,
                  children: [
                    const Text(
                      'RESPONSE LANGUAGE',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.4,
                        color: ShadowTheme.textSecondary,
                      ),
                    ),
                    Wrap(
                      spacing: 8,
                      children: [
                        ChoiceChip(
                          label: const Text('English'),
                          selected: lang == 'en',
                          onSelected: (_) =>
                              widget.service.setPreferredLanguage('en'),
                        ),
                        ChoiceChip(
                          label: const Text('हिन्दी (Hindi)'),
                          selected: lang == 'hi',
                          onSelected: (_) =>
                              widget.service.setPreferredLanguage('hi'),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const Text(
                  'SAMPLE URLS TO TEST',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.4,
                    color: ShadowTheme.textSecondary,
                  ),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _sampleLinks.map((sample) {
                    return ActionChip(
                      backgroundColor: ShadowTheme.bgDeep,
                      side: const BorderSide(color: ShadowTheme.borderSubtle),
                      label: Text(
                        sample['label']!,
                        style: const TextStyle(
                          fontSize: 12,
                          color: ShadowTheme.accentBright,
                        ),
                      ),
                      onPressed: () {
                        setState(() {
                          _urlController.text = sample['url']!;
                        });
                      },
                    );
                  }).toList(),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _urlController,
                  keyboardType: TextInputType.url,
                  style: const TextStyle(
                    fontSize: 14,
                    color: ShadowTheme.textPrimary,
                  ),
                  decoration: const InputDecoration(
                    prefixIcon: Icon(
                      Icons.link_rounded,
                      color: ShadowTheme.accentBright,
                    ),
                    hintText: 'https://example.com/verify-account',
                  ),
                  onSubmitted: (_) => _inspect(),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton.icon(
                    onPressed: _isInspecting ? null : _inspect,
                    icon: _isInspecting
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Icon(Icons.manage_search_rounded),
                    label: Text(
                      _isInspecting
                          ? 'INSPECTING WITH GEMINI AI...'
                          : 'INSPECT LINK',
                    ),
                  ),
                ),
              ],
            ),
          ),

          if (_isInspecting) ...[
            const SizedBox(height: 22),
            const CyberRadarScanner(
              statusLabel: 'URL STRUCTURE & PHISHING SCAN',
              subLabel:
                  'Inspecting domain hierarchy, protocol safety, and deceptive syntax via Serverpod + Gemini AI...',
            ),
          ],

          if (_errorMessage != null && !_isInspecting) ...[
            const SizedBox(height: 20),
            ErrorBannerCard(
              message: _errorMessage!,
              onRetry: _isInspecting ? null : _inspect,
            ),
          ],

          if (_result != null && !_isInspecting && parsedUri != null) ...[
            const SizedBox(height: 20),
            ShadowCard(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'URL STRUCTURE BREAKDOWN',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.4,
                      color: ShadowTheme.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 12,
                    runSpacing: 10,
                    children: [
                      _UrlPartChip(
                        label: 'Scheme',
                        value: parsedUri.scheme.isEmpty
                            ? 'unspecified'
                            : parsedUri.scheme.toUpperCase(),
                      ),
                      _UrlPartChip(
                        label: 'Host / Domain',
                        value:
                            parsedUri.host.isEmpty ? 'unknown' : parsedUri.host,
                      ),
                      _UrlPartChip(
                        label: 'Path',
                        value: parsedUri.path.isEmpty ? '/' : parsedUri.path,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],

          if (_result != null && !_isInspecting) ...[
            const SizedBox(height: 18),
            RiskAssessmentCard(result: _result!),
          ],
        ],
      ),
    );
  }

  Uri? _parseDisplayUri(String raw) {
    if (raw.isEmpty) return null;
    final normalized = raw.startsWith('http://') || raw.startsWith('https://')
        ? raw
        : 'https://$raw';
    return Uri.tryParse(normalized);
  }
}

class _UrlPartChip extends StatelessWidget {
  final String label;
  final String value;

  const _UrlPartChip({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: ShadowTheme.bgDeep,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: ShadowTheme.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 10.5,
              color: ShadowTheme.textMuted,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: const TextStyle(
              fontSize: 13,
              color: ShadowTheme.textPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
