import 'package:material_ui/material_ui.dart';
import 'package:shadow_backend_client/shadow_backend_client.dart';
import '../theme/shadow_theme.dart';

enum RiskLevel {
  high,
  medium,
  low,
}

extension RiskLevelInfo on RiskLevel {
  static RiskLevel fromApi(String raw) {
    switch (raw.trim().toUpperCase()) {
      case 'HIGH':
        return RiskLevel.high;
      case 'LOW':
        return RiskLevel.low;
      case 'MEDIUM':
      default:
        return RiskLevel.medium;
    }
  }

  String get apiValue {
    switch (this) {
      case RiskLevel.high:
        return 'HIGH';
      case RiskLevel.medium:
        return 'MEDIUM';
      case RiskLevel.low:
        return 'LOW';
    }
  }

  String get label {
    switch (this) {
      case RiskLevel.high:
        return 'HIGH RISK';
      case RiskLevel.medium:
        return 'MEDIUM RISK';
      case RiskLevel.low:
        return 'LOW RISK';
    }
  }

  Color get color {
    switch (this) {
      case RiskLevel.high:
        return ShadowTheme.riskHigh;
      case RiskLevel.medium:
        return ShadowTheme.riskMedium;
      case RiskLevel.low:
        return ShadowTheme.riskLow;
    }
  }

  IconData get icon {
    switch (this) {
      case RiskLevel.high:
        return Icons.gpp_bad_rounded;
      case RiskLevel.medium:
        return Icons.warning_amber_rounded;
      case RiskLevel.low:
        return Icons.shield_outlined;
    }
  }
}

enum ScanType {
  message,
  link,
}

extension ScanTypeInfo on ScanType {
  String get apiValue => this == ScanType.link ? 'link' : 'message';

  String get label =>
      this == ScanType.message ? 'Message Scan' : 'Link Inspection';

  IconData get icon =>
      this == ScanType.message ? Icons.sms_failed_outlined : Icons.link_rounded;

  static ScanType fromApi(String raw) {
    return raw.trim().toLowerCase() == 'link'
        ? ScanType.link
        : ScanType.message;
  }
}

class ScanResult {
  final int? id;
  final ScanType type;
  final String input;
  final String language;
  final RiskLevel riskLevel;
  final String scamCategory;
  final List<String> indicators;
  final String explanation;
  final List<String> safetyActions;
  final String modelUsed;
  final DateTime timestamp;

  const ScanResult({
    this.id,
    required this.type,
    required this.input,
    required this.language,
    required this.riskLevel,
    required this.scamCategory,
    required this.indicators,
    required this.explanation,
    required this.safetyActions,
    required this.modelUsed,
    required this.timestamp,
  });

  factory ScanResult.fromServerpod(ScamScanRecord record) {
    return ScanResult(
      id: record.id,
      type: ScanTypeInfo.fromApi(record.scanType),
      input: record.inputText,
      language: record.language,
      riskLevel: RiskLevelInfo.fromApi(record.riskLevel),
      scamCategory: record.scamCategory,
      indicators: List<String>.from(record.indicators),
      explanation: record.explanation,
      safetyActions: List<String>.from(record.safetyActions),
      modelUsed: record.modelUsed,
      timestamp: record.createdAt.toLocal(),
    );
  }
}

class CommunityReportItem {
  final int? id;
  final String reportTitle;
  final String scamType;
  final String description;
  final String? suspiciousContent;
  final String platform;
  final String language;
  final RiskLevel riskLevel;
  final String status;
  final DateTime createdAt;

  const CommunityReportItem({
    this.id,
    required this.reportTitle,
    required this.scamType,
    required this.description,
    this.suspiciousContent,
    required this.platform,
    required this.language,
    required this.riskLevel,
    required this.status,
    required this.createdAt,
  });

  factory CommunityReportItem.fromServerpod(CommunityReport record) {
    return CommunityReportItem(
      id: record.id,
      reportTitle: record.reportTitle,
      scamType: record.scamType,
      description: record.description,
      suspiciousContent: record.suspiciousContent,
      platform: record.platform,
      language: record.language,
      riskLevel: RiskLevelInfo.fromApi(record.riskLevel),
      status: record.status,
      createdAt: record.createdAt.toLocal(),
    );
  }
}
