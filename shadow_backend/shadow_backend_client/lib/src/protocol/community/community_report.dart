/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class CommunityReport
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CommunityReport._({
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

  factory CommunityReport({
    int? id,
    required String reportTitle,
    required String scamType,
    required String description,
    String? suspiciousContent,
    required String platform,
    required String language,
    required String riskLevel,
    required String status,
    required DateTime createdAt,
  }) = _CommunityReportImpl;

  factory CommunityReport.fromJson(Map<String, dynamic> jsonSerialization) {
    return CommunityReport(
      id: jsonSerialization['id'] as int?,
      reportTitle: jsonSerialization['reportTitle'] as String,
      scamType: jsonSerialization['scamType'] as String,
      description: jsonSerialization['description'] as String,
      suspiciousContent: jsonSerialization['suspiciousContent'] as String?,
      platform: jsonSerialization['platform'] as String,
      language: jsonSerialization['language'] as String,
      riskLevel: jsonSerialization['riskLevel'] as String,
      status: jsonSerialization['status'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String reportTitle;

  String scamType;

  String description;

  String? suspiciousContent;

  String platform;

  String language;

  String riskLevel;

  String status;

  DateTime createdAt;

  /// Returns a shallow copy of this [CommunityReport]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CommunityReport copyWith({
    int? id,
    String? reportTitle,
    String? scamType,
    String? description,
    String? suspiciousContent,
    String? platform,
    String? language,
    String? riskLevel,
    String? status,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CommunityReport',
      if (id != null) 'id': id,
      'reportTitle': reportTitle,
      'scamType': scamType,
      'description': description,
      if (suspiciousContent != null) 'suspiciousContent': suspiciousContent,
      'platform': platform,
      'language': language,
      'riskLevel': riskLevel,
      'status': status,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CommunityReport',
      if (id != null) 'id': id,
      'reportTitle': reportTitle,
      'scamType': scamType,
      'description': description,
      if (suspiciousContent != null) 'suspiciousContent': suspiciousContent,
      'platform': platform,
      'language': language,
      'riskLevel': riskLevel,
      'status': status,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CommunityReportImpl extends CommunityReport {
  _CommunityReportImpl({
    int? id,
    required String reportTitle,
    required String scamType,
    required String description,
    String? suspiciousContent,
    required String platform,
    required String language,
    required String riskLevel,
    required String status,
    required DateTime createdAt,
  }) : super._(
         id: id,
         reportTitle: reportTitle,
         scamType: scamType,
         description: description,
         suspiciousContent: suspiciousContent,
         platform: platform,
         language: language,
         riskLevel: riskLevel,
         status: status,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [CommunityReport]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CommunityReport copyWith({
    Object? id = _Undefined,
    String? reportTitle,
    String? scamType,
    String? description,
    Object? suspiciousContent = _Undefined,
    String? platform,
    String? language,
    String? riskLevel,
    String? status,
    DateTime? createdAt,
  }) {
    return CommunityReport(
      id: id is int? ? id : this.id,
      reportTitle: reportTitle ?? this.reportTitle,
      scamType: scamType ?? this.scamType,
      description: description ?? this.description,
      suspiciousContent: suspiciousContent is String?
          ? suspiciousContent
          : this.suspiciousContent,
      platform: platform ?? this.platform,
      language: language ?? this.language,
      riskLevel: riskLevel ?? this.riskLevel,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
