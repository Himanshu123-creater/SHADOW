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
import 'package:shadow_backend_client/src/protocol/protocol.dart' as _i0kwx8to;

abstract class ScamScanRecord
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ScamScanRecord._({
    this.id,
    this.userId,
    required this.scanType,
    required this.inputText,
    required this.language,
    required this.riskLevel,
    required this.scamCategory,
    required this.indicators,
    required this.explanation,
    required this.safetyActions,
    required this.modelUsed,
    required this.createdAt,
  });

  factory ScamScanRecord({
    int? id,
    String? userId,
    required String scanType,
    required String inputText,
    required String language,
    required String riskLevel,
    required String scamCategory,
    required List<String> indicators,
    required String explanation,
    required List<String> safetyActions,
    required String modelUsed,
    required DateTime createdAt,
  }) = _ScamScanRecordImpl;

  factory ScamScanRecord.fromJson(Map<String, dynamic> jsonSerialization) {
    return ScamScanRecord(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as String?,
      scanType: jsonSerialization['scanType'] as String,
      inputText: jsonSerialization['inputText'] as String,
      language: jsonSerialization['language'] as String,
      riskLevel: jsonSerialization['riskLevel'] as String,
      scamCategory: jsonSerialization['scamCategory'] as String,
      indicators: _i0kwx8to.Protocol().deserialize<List<String>>(
        jsonSerialization['indicators'],
      ),
      explanation: jsonSerialization['explanation'] as String,
      safetyActions: _i0kwx8to.Protocol().deserialize<List<String>>(
        jsonSerialization['safetyActions'],
      ),
      modelUsed: jsonSerialization['modelUsed'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String? userId;

  String scanType;

  String inputText;

  String language;

  String riskLevel;

  String scamCategory;

  List<String> indicators;

  String explanation;

  List<String> safetyActions;

  String modelUsed;

  DateTime createdAt;

  /// Returns a shallow copy of this [ScamScanRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ScamScanRecord copyWith({
    int? id,
    String? userId,
    String? scanType,
    String? inputText,
    String? language,
    String? riskLevel,
    String? scamCategory,
    List<String>? indicators,
    String? explanation,
    List<String>? safetyActions,
    String? modelUsed,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ScamScanRecord',
      if (id != null) 'id': id,
      if (userId != null) 'userId': userId,
      'scanType': scanType,
      'inputText': inputText,
      'language': language,
      'riskLevel': riskLevel,
      'scamCategory': scamCategory,
      'indicators': indicators.toJson(),
      'explanation': explanation,
      'safetyActions': safetyActions.toJson(),
      'modelUsed': modelUsed,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ScamScanRecord',
      if (id != null) 'id': id,
      if (userId != null) 'userId': userId,
      'scanType': scanType,
      'inputText': inputText,
      'language': language,
      'riskLevel': riskLevel,
      'scamCategory': scamCategory,
      'indicators': indicators.toJson(),
      'explanation': explanation,
      'safetyActions': safetyActions.toJson(),
      'modelUsed': modelUsed,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ScamScanRecordImpl extends ScamScanRecord {
  _ScamScanRecordImpl({
    int? id,
    String? userId,
    required String scanType,
    required String inputText,
    required String language,
    required String riskLevel,
    required String scamCategory,
    required List<String> indicators,
    required String explanation,
    required List<String> safetyActions,
    required String modelUsed,
    required DateTime createdAt,
  }) : super._(
         id: id,
         userId: userId,
         scanType: scanType,
         inputText: inputText,
         language: language,
         riskLevel: riskLevel,
         scamCategory: scamCategory,
         indicators: indicators,
         explanation: explanation,
         safetyActions: safetyActions,
         modelUsed: modelUsed,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ScamScanRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ScamScanRecord copyWith({
    Object? id = _Undefined,
    Object? userId = _Undefined,
    String? scanType,
    String? inputText,
    String? language,
    String? riskLevel,
    String? scamCategory,
    List<String>? indicators,
    String? explanation,
    List<String>? safetyActions,
    String? modelUsed,
    DateTime? createdAt,
  }) {
    return ScamScanRecord(
      id: id is int? ? id : this.id,
      userId: userId is String? ? userId : this.userId,
      scanType: scanType ?? this.scanType,
      inputText: inputText ?? this.inputText,
      language: language ?? this.language,
      riskLevel: riskLevel ?? this.riskLevel,
      scamCategory: scamCategory ?? this.scamCategory,
      indicators: indicators ?? this.indicators.map((e0) => e0).toList(),
      explanation: explanation ?? this.explanation,
      safetyActions:
          safetyActions ?? this.safetyActions.map((e0) => e0).toList(),
      modelUsed: modelUsed ?? this.modelUsed,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
