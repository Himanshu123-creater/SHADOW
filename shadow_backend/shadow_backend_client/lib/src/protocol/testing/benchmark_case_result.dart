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

abstract class BenchmarkCaseResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  BenchmarkCaseResult._({
    this.id,
    required this.runId,
    required this.caseCode,
    required this.scanType,
    required this.language,
    required this.inputText,
    required this.expectedRiskLevel,
    this.actualRiskLevel,
    required this.expectedCategory,
    this.actualCategory,
    required this.passed,
    required this.latencyMs,
    this.errorMessage,
    required this.createdAt,
  });

  factory BenchmarkCaseResult({
    int? id,
    required int runId,
    required String caseCode,
    required String scanType,
    required String language,
    required String inputText,
    required String expectedRiskLevel,
    String? actualRiskLevel,
    required String expectedCategory,
    String? actualCategory,
    required bool passed,
    required int latencyMs,
    String? errorMessage,
    required DateTime createdAt,
  }) = _BenchmarkCaseResultImpl;

  factory BenchmarkCaseResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return BenchmarkCaseResult(
      id: jsonSerialization['id'] as int?,
      runId: jsonSerialization['runId'] as int,
      caseCode: jsonSerialization['caseCode'] as String,
      scanType: jsonSerialization['scanType'] as String,
      language: jsonSerialization['language'] as String,
      inputText: jsonSerialization['inputText'] as String,
      expectedRiskLevel: jsonSerialization['expectedRiskLevel'] as String,
      actualRiskLevel: jsonSerialization['actualRiskLevel'] as String?,
      expectedCategory: jsonSerialization['expectedCategory'] as String,
      actualCategory: jsonSerialization['actualCategory'] as String?,
      passed: _isc.BoolJsonExtension.fromJson(jsonSerialization['passed']),
      latencyMs: jsonSerialization['latencyMs'] as int,
      errorMessage: jsonSerialization['errorMessage'] as String?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int runId;

  String caseCode;

  String scanType;

  String language;

  String inputText;

  String expectedRiskLevel;

  String? actualRiskLevel;

  String expectedCategory;

  String? actualCategory;

  bool passed;

  int latencyMs;

  String? errorMessage;

  DateTime createdAt;

  /// Returns a shallow copy of this [BenchmarkCaseResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  BenchmarkCaseResult copyWith({
    int? id,
    int? runId,
    String? caseCode,
    String? scanType,
    String? language,
    String? inputText,
    String? expectedRiskLevel,
    String? actualRiskLevel,
    String? expectedCategory,
    String? actualCategory,
    bool? passed,
    int? latencyMs,
    String? errorMessage,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BenchmarkCaseResult',
      if (id != null) 'id': id,
      'runId': runId,
      'caseCode': caseCode,
      'scanType': scanType,
      'language': language,
      'inputText': inputText,
      'expectedRiskLevel': expectedRiskLevel,
      if (actualRiskLevel != null) 'actualRiskLevel': actualRiskLevel,
      'expectedCategory': expectedCategory,
      if (actualCategory != null) 'actualCategory': actualCategory,
      'passed': passed,
      'latencyMs': latencyMs,
      if (errorMessage != null) 'errorMessage': errorMessage,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'BenchmarkCaseResult',
      if (id != null) 'id': id,
      'runId': runId,
      'caseCode': caseCode,
      'scanType': scanType,
      'language': language,
      'inputText': inputText,
      'expectedRiskLevel': expectedRiskLevel,
      if (actualRiskLevel != null) 'actualRiskLevel': actualRiskLevel,
      'expectedCategory': expectedCategory,
      if (actualCategory != null) 'actualCategory': actualCategory,
      'passed': passed,
      'latencyMs': latencyMs,
      if (errorMessage != null) 'errorMessage': errorMessage,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _BenchmarkCaseResultImpl extends BenchmarkCaseResult {
  _BenchmarkCaseResultImpl({
    int? id,
    required int runId,
    required String caseCode,
    required String scanType,
    required String language,
    required String inputText,
    required String expectedRiskLevel,
    String? actualRiskLevel,
    required String expectedCategory,
    String? actualCategory,
    required bool passed,
    required int latencyMs,
    String? errorMessage,
    required DateTime createdAt,
  }) : super._(
         id: id,
         runId: runId,
         caseCode: caseCode,
         scanType: scanType,
         language: language,
         inputText: inputText,
         expectedRiskLevel: expectedRiskLevel,
         actualRiskLevel: actualRiskLevel,
         expectedCategory: expectedCategory,
         actualCategory: actualCategory,
         passed: passed,
         latencyMs: latencyMs,
         errorMessage: errorMessage,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [BenchmarkCaseResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  BenchmarkCaseResult copyWith({
    Object? id = _Undefined,
    int? runId,
    String? caseCode,
    String? scanType,
    String? language,
    String? inputText,
    String? expectedRiskLevel,
    Object? actualRiskLevel = _Undefined,
    String? expectedCategory,
    Object? actualCategory = _Undefined,
    bool? passed,
    int? latencyMs,
    Object? errorMessage = _Undefined,
    DateTime? createdAt,
  }) {
    return BenchmarkCaseResult(
      id: id is int? ? id : this.id,
      runId: runId ?? this.runId,
      caseCode: caseCode ?? this.caseCode,
      scanType: scanType ?? this.scanType,
      language: language ?? this.language,
      inputText: inputText ?? this.inputText,
      expectedRiskLevel: expectedRiskLevel ?? this.expectedRiskLevel,
      actualRiskLevel: actualRiskLevel is String?
          ? actualRiskLevel
          : this.actualRiskLevel,
      expectedCategory: expectedCategory ?? this.expectedCategory,
      actualCategory: actualCategory is String?
          ? actualCategory
          : this.actualCategory,
      passed: passed ?? this.passed,
      latencyMs: latencyMs ?? this.latencyMs,
      errorMessage: errorMessage is String? ? errorMessage : this.errorMessage,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
