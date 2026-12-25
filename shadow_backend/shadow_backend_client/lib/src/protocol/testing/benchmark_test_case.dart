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

abstract class BenchmarkTestCase
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  BenchmarkTestCase._({
    required this.caseCode,
    required this.scanType,
    required this.language,
    required this.inputText,
    required this.expectedRiskLevel,
    required this.expectedCategory,
  });

  factory BenchmarkTestCase({
    required String caseCode,
    required String scanType,
    required String language,
    required String inputText,
    required String expectedRiskLevel,
    required String expectedCategory,
  }) = _BenchmarkTestCaseImpl;

  factory BenchmarkTestCase.fromJson(Map<String, dynamic> jsonSerialization) {
    return BenchmarkTestCase(
      caseCode: jsonSerialization['caseCode'] as String,
      scanType: jsonSerialization['scanType'] as String,
      language: jsonSerialization['language'] as String,
      inputText: jsonSerialization['inputText'] as String,
      expectedRiskLevel: jsonSerialization['expectedRiskLevel'] as String,
      expectedCategory: jsonSerialization['expectedCategory'] as String,
    );
  }

  String caseCode;

  String scanType;

  String language;

  String inputText;

  String expectedRiskLevel;

  String expectedCategory;

  /// Returns a shallow copy of this [BenchmarkTestCase]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  BenchmarkTestCase copyWith({
    String? caseCode,
    String? scanType,
    String? language,
    String? inputText,
    String? expectedRiskLevel,
    String? expectedCategory,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BenchmarkTestCase',
      'caseCode': caseCode,
      'scanType': scanType,
      'language': language,
      'inputText': inputText,
      'expectedRiskLevel': expectedRiskLevel,
      'expectedCategory': expectedCategory,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'BenchmarkTestCase',
      'caseCode': caseCode,
      'scanType': scanType,
      'language': language,
      'inputText': inputText,
      'expectedRiskLevel': expectedRiskLevel,
      'expectedCategory': expectedCategory,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _BenchmarkTestCaseImpl extends BenchmarkTestCase {
  _BenchmarkTestCaseImpl({
    required String caseCode,
    required String scanType,
    required String language,
    required String inputText,
    required String expectedRiskLevel,
    required String expectedCategory,
  }) : super._(
         caseCode: caseCode,
         scanType: scanType,
         language: language,
         inputText: inputText,
         expectedRiskLevel: expectedRiskLevel,
         expectedCategory: expectedCategory,
       );

  /// Returns a shallow copy of this [BenchmarkTestCase]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  BenchmarkTestCase copyWith({
    String? caseCode,
    String? scanType,
    String? language,
    String? inputText,
    String? expectedRiskLevel,
    String? expectedCategory,
  }) {
    return BenchmarkTestCase(
      caseCode: caseCode ?? this.caseCode,
      scanType: scanType ?? this.scanType,
      language: language ?? this.language,
      inputText: inputText ?? this.inputText,
      expectedRiskLevel: expectedRiskLevel ?? this.expectedRiskLevel,
      expectedCategory: expectedCategory ?? this.expectedCategory,
    );
  }
}
