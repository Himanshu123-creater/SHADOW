import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

class GeminiAnalysisOutput {
  final String riskLevel;
  final String scamCategory;
  final List<String> indicators;
  final String explanation;
  final List<String> safetyActions;
  final String modelUsed;

  const GeminiAnalysisOutput({
    required this.riskLevel,
    required this.scamCategory,
    required this.indicators,
    required this.explanation,
    required this.safetyActions,
    required this.modelUsed,
  });
}

class GeminiScamAnalyzer {
  static const String defaultModel = 'gemini-3.5-flash-lite';

  final http.Client _httpClient;
  final String? _overrideApiKey;

  GeminiScamAnalyzer({
    http.Client? httpClient,
    String? overrideApiKey,
  })  : _httpClient = httpClient ?? http.Client(),
        _overrideApiKey = overrideApiKey;

  String resolveApiKey(Session session) {
    final override = _overrideApiKey?.trim();
    if (override != null && override.isNotEmpty) {
      return override;
    }

    final fromPasswords = session.passwords['geminiApiKey']?.trim();
    if (fromPasswords != null &&
        fromPasswords.isNotEmpty &&
        fromPasswords != 'YOUR_GEMINI_API_KEY') {
      return fromPasswords;
    }

    final fromEnv = Platform.environment['GEMINI_API_KEY']?.trim();
    if (fromEnv != null && fromEnv.isNotEmpty) {
      return fromEnv;
    }

    throw ScamAnalysisException(
      code: 'API_KEY_MISSING',
      message:
          'GEMINI_API_KEY is not configured on the server. Add geminiApiKey to config/passwords.yaml or set the GEMINI_API_KEY environment variable.',
    );
  }

  Future<GeminiAnalysisOutput> analyze({
    required Session session,
    required String inputText,
    required String scanType,
    required String language,
  }) async {
    final apiKey = resolveApiKey(session);
    final normalizedLang = language == 'hi' ? 'hi' : 'en';
    final normalizedType = scanType == 'link' ? 'link' : 'message';

    final uri = Uri.parse(
      'https://generativelanguage.googleapis.com/v1beta/models/$defaultModel:generateContent',
    );

    final systemPrompt = _buildSystemPrompt(
      scanType: normalizedType,
      language: normalizedLang,
    );

    final payload = {
      'systemInstruction': {
        'parts': [
          {'text': systemPrompt},
        ],
      },
      'contents': [
        {
          'role': 'user',
          'parts': [
            {
              'text':
                  'Analyze this ${normalizedType == 'link' ? 'URL/link' : 'SMS/WhatsApp/message'} for digital fraud risk:\n\n$inputText',
            },
          ],
        },
      ],
      'generationConfig': {
        'temperature': 0.2,
        'responseMimeType': 'application/json',
        'responseSchema': {
          'type': 'OBJECT',
          'properties': {
            'riskLevel': {
              'type': 'STRING',
              'enum': ['LOW', 'MEDIUM', 'HIGH'],
            },
            'scamCategory': {'type': 'STRING'},
            'indicators': {
              'type': 'ARRAY',
              'items': {'type': 'STRING'},
            },
            'explanation': {'type': 'STRING'},
            'safetyActions': {
              'type': 'ARRAY',
              'items': {'type': 'STRING'},
            },
          },
          'required': [
            'riskLevel',
            'scamCategory',
            'indicators',
            'explanation',
            'safetyActions',
          ],
        },
      },
    };

    http.Response response;
    try {
      response = await _httpClient
          .post(
            uri,
            headers: {
              'Content-Type': 'application/json',
              'x-goog-api-key': apiKey,
            },
            body: jsonEncode(payload),
          )
          .timeout(const Duration(seconds: 30));
    } catch (e) {
      throw ScamAnalysisException(
        code: 'AI_NETWORK_ERROR',
        message: 'Failed to reach Gemini API: $e',
      );
    }

    if (response.statusCode < 200 || response.statusCode >= 300) {
      final status = response.statusCode;
      String? detail;
      try {
        final errJson = jsonDecode(response.body) as Map<String, dynamic>;
        final errMsg = (errJson['error'] as Map<String, dynamic>?)?['message'];
        if (errMsg is String && errMsg.trim().isNotEmpty) {
          detail = errMsg.trim();
        }
      } catch (_) {}
      throw ScamAnalysisException(
        code: 'AI_API_ERROR',
        message: detail != null
            ? 'Gemini API error (HTTP $status): $detail'
            : 'Gemini API error (HTTP $status)',
      );
    }

    try {
      final bodyJson = jsonDecode(response.body) as Map<String, dynamic>;
      final candidates = bodyJson['candidates'] as List<dynamic>?;
      if (candidates == null || candidates.isEmpty) {
        throw const FormatException('No candidates returned by Gemini.');
      }

      final content =
          (candidates.first as Map<String, dynamic>)['content'] as Map<String, dynamic>?;
      final parts = content?['parts'] as List<dynamic>?;
      final rawText = (parts?.first as Map<String, dynamic>?)?['text'] as String?;
      if (rawText == null || rawText.trim().isEmpty) {
        throw const FormatException('Empty response text from Gemini.');
      }

      final parsed = jsonDecode(rawText) as Map<String, dynamic>;
      final risk = _normalizeRiskLevel(parsed['riskLevel'] as String?);
      final category = (parsed['scamCategory'] as String?)?.trim();
      final explanation = (parsed['explanation'] as String?)?.trim();
      final indicators = _toStringList(parsed['indicators']);
      final actions = _toStringList(parsed['safetyActions']);

      return GeminiAnalysisOutput(
        riskLevel: risk,
        scamCategory: (category != null && category.isNotEmpty)
            ? category
            : 'Unclassified / Advisory',
        indicators: indicators,
        explanation: (explanation != null && explanation.isNotEmpty)
            ? explanation
            : 'Advisory assessment completed. Verify through official channels.',
        safetyActions: actions.isNotEmpty
            ? actions
            : [
                normalizedLang == 'hi'
                    ? 'किसी भी अनजान लिंक पर क्लिक न करें और न ही OTP साझा करें।'
                    : 'Do not click unknown links or share OTPs, PINs, or passwords.',
              ],
        modelUsed: defaultModel,
      );
    } catch (e) {
      if (e is ScamAnalysisException) rethrow;
      throw ScamAnalysisException(
        code: 'AI_PARSE_ERROR',
        message: 'Could not parse Gemini response: $e',
      );
    }
  }

  String _buildSystemPrompt({
    required String scanType,
    required String language,
  }) {
    final langInstruction = language == 'hi'
        ? 'Write scamCategory, indicators, explanation, and safetyActions in clear, natural Hindi (Devanagari script). Keep riskLevel strictly as LOW, MEDIUM, or HIGH.'
        : 'Write scamCategory, indicators, explanation, and safetyActions in clear English. Keep riskLevel strictly as LOW, MEDIUM, or HIGH.';

    return '''
You are SHADOW, an advisory digital fraud analyst focused on Indian and global SMS, WhatsApp, UPI, KYC, phishing, and link scams.

Strict rules you MUST follow:
1. Never claim 100% certainty. Even if riskLevel is LOW, remind the user that absence of obvious red flags does not guarantee safety.
2. Do not automatically trust messages or URLs.
3. Treat your output strictly as advisory guidance, not a legal or definitive verdict.
4. If the input has insufficient information (e.g., too short, vague, or missing context), state that honestly in the explanation and set scamCategory appropriately (e.g., "Insufficient Information" or English/Hindi equivalent).
5. Do not invent scam reports, statistics, or external evidence that is not present in the user's input.
6. Analyze the provided $scanType carefully for urgency, OTP/PIN requests, impersonation, suspicious domains/shorteners/IPs, remote-access apps, or reward lures.
7. $langInstruction
''';
  }

  String _normalizeRiskLevel(String? raw) {
    final upper = (raw ?? '').trim().toUpperCase();
    if (upper == 'HIGH' || upper == 'MEDIUM' || upper == 'LOW') {
      return upper;
    }
    return 'MEDIUM';
  }

  List<String> _toStringList(dynamic value) {
    if (value is! List) return const [];
    return value
        .map((e) => e.toString().trim())
        .where((s) => s.isNotEmpty)
        .toList();
  }
}
