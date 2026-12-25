import 'package:material_ui/material_ui.dart';
import '../models/shadow_models.dart';
import '../services/shadow_api_service.dart';
import '../theme/shadow_theme.dart';
import '../widgets/shadow_widgets.dart';

class ScamScannerScreen extends StatefulWidget {
  final ShadowApiService service;

  const ScamScannerScreen({super.key, required this.service});

  @override
  State<ScamScannerScreen> createState() => _ScamScannerScreenState();
}

class _ScamScannerScreenState extends State<ScamScannerScreen> {
  final TextEditingController _controller = TextEditingController();
  ScanResult? _latestResult;
  String? _errorMessage;
  bool _isAnalyzing = false;

  static const List<Map<String, String>> _sampleMessages = [
    {
      'label': 'KYC Block SMS',
      'text':
          'URGENT: Your bank KYC is suspended today. Click http://kyc-update-secure.xyz and share your OTP to avoid account block.',
    },
    {
      'label': 'UPI Reward Lure',
      'text':
          'Congratulations! You won Rs 15,000 UPI cashback. Claim your reward now via https://bit.ly/claim-upi-bonus before it expires.',
    },
    {
      'label': 'Remote App Trap',
      'text':
          'Your courier is on hold. Install AnyDesk QuickSupport APK and share the 9-digit code with our executive immediately.',
    },
    {
      'label': 'Regular Message',
      'text':
          'Hi, I reached the metro station. Let me know once you leave from home.',
    },
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _analyze() async {
    final text = _controller.text.trim();
    if (text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Paste or enter a message to analyze.')),
      );
      return;
    }

    setState(() {
      _isAnalyzing = true;
      _errorMessage = null;
    });

    try {
      final result = await widget.service.analyzeInput(
        inputText: text,
        scanType: ScanType.message,
      );
      if (!mounted) return;
      setState(() {
        _latestResult = result;
        _isAnalyzing = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage = e.toString();
        _isAnalyzing = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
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
                'AI Scam Scanner',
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
            'Paste suspicious SMS, WhatsApp, or email text below. Analysis runs securely on the Serverpod '
            'backend using Gemini AI and saves results to PostgreSQL.',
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
                  'TRY SAMPLE MESSAGES',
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
                  children: _sampleMessages.map((sample) {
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
                          _controller.text = sample['text']!;
                        });
                      },
                    );
                  }).toList(),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _controller,
                  maxLines: 5,
                  style: const TextStyle(
                    fontSize: 14,
                    color: ShadowTheme.textPrimary,
                    height: 1.5,
                  ),
                  decoration: const InputDecoration(
                    hintText:
                        'Paste suspicious SMS, WhatsApp message, or unknown text here...',
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 52,
                        child: ElevatedButton.icon(
                          onPressed: _isAnalyzing ? null : _analyze,
                          icon: _isAnalyzing
                              ? const SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                )
                              : const Icon(Icons.radar_rounded),
                          label: Text(
                            _isAnalyzing
                                ? 'SCANNING WITH GEMINI AI...'
                                : 'ANALYZE MESSAGE',
                          ),
                        ),
                      ),
                    ),
                    if (_controller.text.isNotEmpty ||
                        _latestResult != null ||
                        _errorMessage != null) ...[
                      const SizedBox(width: 10),
                      IconButton(
                        tooltip: 'Clear',
                        onPressed: () {
                          setState(() {
                            _controller.clear();
                            _latestResult = null;
                            _errorMessage = null;
                          });
                        },
                        style: IconButton.styleFrom(
                          backgroundColor: ShadowTheme.bgDeep,
                          side:
                              const BorderSide(color: ShadowTheme.borderSubtle),
                          padding: const EdgeInsets.all(14),
                        ),
                        icon: const Icon(
                          Icons.delete_outline_rounded,
                          color: ShadowTheme.textSecondary,
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),

          if (_isAnalyzing) ...[
            const SizedBox(height: 22),
            const CyberRadarScanner(
              statusLabel: 'DEEP AI THREAT SCAN IN PROGRESS',
              subLabel:
                  'Analyzing linguistic urgency, credential lures, and phishing patterns via Serverpod + Gemini AI...',
            ),
          ],

          if (_errorMessage != null && !_isAnalyzing) ...[
            const SizedBox(height: 20),
            ErrorBannerCard(
              message: _errorMessage!,
              onRetry: _isAnalyzing ? null : _analyze,
            ),
          ],

          if (_latestResult != null && !_isAnalyzing) ...[
            const SizedBox(height: 22),
            RiskAssessmentCard(result: _latestResult!),
          ],
        ],
      ),
    );
  }
}
