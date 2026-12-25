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

abstract class RecentScanSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RecentScanSummary._({
    this.id,
    required this.scanType,
    required this.riskLevel,
    required this.scamCategory,
    required this.language,
    required this.createdAt,
  });

  factory RecentScanSummary({
    int? id,
    required String scanType,
    required String riskLevel,
    required String scamCategory,
    required String language,
    required DateTime createdAt,
  }) = _RecentScanSummaryImpl;

  factory RecentScanSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return RecentScanSummary(
      id: jsonSerialization['id'] as int?,
      scanType: jsonSerialization['scanType'] as String,
      riskLevel: jsonSerialization['riskLevel'] as String,
      scamCategory: jsonSerialization['scamCategory'] as String,
      language: jsonSerialization['language'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  int? id;

  String scanType;

  String riskLevel;

  String scamCategory;

  String language;

  DateTime createdAt;

  /// Returns a shallow copy of this [RecentScanSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RecentScanSummary copyWith({
    int? id,
    String? scanType,
    String? riskLevel,
    String? scamCategory,
    String? language,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RecentScanSummary',
      if (id != null) 'id': id,
      'scanType': scanType,
      'riskLevel': riskLevel,
      'scamCategory': scamCategory,
      'language': language,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RecentScanSummary',
      if (id != null) 'id': id,
      'scanType': scanType,
      'riskLevel': riskLevel,
      'scamCategory': scamCategory,
      'language': language,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RecentScanSummaryImpl extends RecentScanSummary {
  _RecentScanSummaryImpl({
    int? id,
    required String scanType,
    required String riskLevel,
    required String scamCategory,
    required String language,
    required DateTime createdAt,
  }) : super._(
         id: id,
         scanType: scanType,
         riskLevel: riskLevel,
         scamCategory: scamCategory,
         language: language,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [RecentScanSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RecentScanSummary copyWith({
    Object? id = _Undefined,
    String? scanType,
    String? riskLevel,
    String? scamCategory,
    String? language,
    DateTime? createdAt,
  }) {
    return RecentScanSummary(
      id: id is int? ? id : this.id,
      scanType: scanType ?? this.scanType,
      riskLevel: riskLevel ?? this.riskLevel,
      scamCategory: scamCategory ?? this.scamCategory,
      language: language ?? this.language,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
