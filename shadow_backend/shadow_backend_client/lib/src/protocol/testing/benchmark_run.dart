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

abstract class BenchmarkRun
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  BenchmarkRun._({
    this.id,
    required this.name,
    required this.modelUsed,
    required this.status,
    required this.totalCases,
    int? evaluatedCases,
    required this.passedCases,
    required this.failedCases,
    required this.errorCases,
    required this.accuracy,
    double? completionRate,
    required this.precision,
    required this.recall,
    required this.f1Score,
    required this.falsePositives,
    required this.falseNegatives,
    required this.startedAt,
    this.completedAt,
  }) : evaluatedCases = evaluatedCases ?? 0,
       completionRate = completionRate ?? 0.0;

  factory BenchmarkRun({
    int? id,
    required String name,
    required String modelUsed,
    required String status,
    required int totalCases,
    int? evaluatedCases,
    required int passedCases,
    required int failedCases,
    required int errorCases,
    required double accuracy,
    double? completionRate,
    required double precision,
    required double recall,
    required double f1Score,
    required int falsePositives,
    required int falseNegatives,
    required DateTime startedAt,
    DateTime? completedAt,
  }) = _BenchmarkRunImpl;

  factory BenchmarkRun.fromJson(Map<String, dynamic> jsonSerialization) {
    return BenchmarkRun(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      modelUsed: jsonSerialization['modelUsed'] as String,
      status: jsonSerialization['status'] as String,
      totalCases: jsonSerialization['totalCases'] as int,
      evaluatedCases: jsonSerialization['evaluatedCases'] as int?,
      passedCases: jsonSerialization['passedCases'] as int,
      failedCases: jsonSerialization['failedCases'] as int,
      errorCases: jsonSerialization['errorCases'] as int,
      accuracy: (jsonSerialization['accuracy'] as num).toDouble(),
      completionRate: (jsonSerialization['completionRate'] as num?)?.toDouble(),
      precision: (jsonSerialization['precision'] as num).toDouble(),
      recall: (jsonSerialization['recall'] as num).toDouble(),
      f1Score: (jsonSerialization['f1Score'] as num).toDouble(),
      falsePositives: jsonSerialization['falsePositives'] as int,
      falseNegatives: jsonSerialization['falseNegatives'] as int,
      startedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['startedAt'],
      ),
      completedAt: jsonSerialization['completedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['completedAt'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String name;

  String modelUsed;

  String status;

  int totalCases;

  int evaluatedCases;

  int passedCases;

  int failedCases;

  int errorCases;

  double accuracy;

  double completionRate;

  double precision;

  double recall;

  double f1Score;

  int falsePositives;

  int falseNegatives;

  DateTime startedAt;

  DateTime? completedAt;

  /// Returns a shallow copy of this [BenchmarkRun]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  BenchmarkRun copyWith({
    int? id,
    String? name,
    String? modelUsed,
    String? status,
    int? totalCases,
    int? evaluatedCases,
    int? passedCases,
    int? failedCases,
    int? errorCases,
    double? accuracy,
    double? completionRate,
    double? precision,
    double? recall,
    double? f1Score,
    int? falsePositives,
    int? falseNegatives,
    DateTime? startedAt,
    DateTime? completedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BenchmarkRun',
      if (id != null) 'id': id,
      'name': name,
      'modelUsed': modelUsed,
      'status': status,
      'totalCases': totalCases,
      'evaluatedCases': evaluatedCases,
      'passedCases': passedCases,
      'failedCases': failedCases,
      'errorCases': errorCases,
      'accuracy': accuracy,
      'completionRate': completionRate,
      'precision': precision,
      'recall': recall,
      'f1Score': f1Score,
      'falsePositives': falsePositives,
      'falseNegatives': falseNegatives,
      'startedAt': startedAt.toJson(),
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'BenchmarkRun',
      if (id != null) 'id': id,
      'name': name,
      'modelUsed': modelUsed,
      'status': status,
      'totalCases': totalCases,
      'evaluatedCases': evaluatedCases,
      'passedCases': passedCases,
      'failedCases': failedCases,
      'errorCases': errorCases,
      'accuracy': accuracy,
      'completionRate': completionRate,
      'precision': precision,
      'recall': recall,
      'f1Score': f1Score,
      'falsePositives': falsePositives,
      'falseNegatives': falseNegatives,
      'startedAt': startedAt.toJson(),
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _BenchmarkRunImpl extends BenchmarkRun {
  _BenchmarkRunImpl({
    int? id,
    required String name,
    required String modelUsed,
    required String status,
    required int totalCases,
    int? evaluatedCases,
    required int passedCases,
    required int failedCases,
    required int errorCases,
    required double accuracy,
    double? completionRate,
    required double precision,
    required double recall,
    required double f1Score,
    required int falsePositives,
    required int falseNegatives,
    required DateTime startedAt,
    DateTime? completedAt,
  }) : super._(
         id: id,
         name: name,
         modelUsed: modelUsed,
         status: status,
         totalCases: totalCases,
         evaluatedCases: evaluatedCases,
         passedCases: passedCases,
         failedCases: failedCases,
         errorCases: errorCases,
         accuracy: accuracy,
         completionRate: completionRate,
         precision: precision,
         recall: recall,
         f1Score: f1Score,
         falsePositives: falsePositives,
         falseNegatives: falseNegatives,
         startedAt: startedAt,
         completedAt: completedAt,
       );

  /// Returns a shallow copy of this [BenchmarkRun]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  BenchmarkRun copyWith({
    Object? id = _Undefined,
    String? name,
    String? modelUsed,
    String? status,
    int? totalCases,
    int? evaluatedCases,
    int? passedCases,
    int? failedCases,
    int? errorCases,
    double? accuracy,
    double? completionRate,
    double? precision,
    double? recall,
    double? f1Score,
    int? falsePositives,
    int? falseNegatives,
    DateTime? startedAt,
    DateTime? completedAt = const _isc.$UndefinedDateTime(),
  }) {
    return BenchmarkRun(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      modelUsed: modelUsed ?? this.modelUsed,
      status: status ?? this.status,
      totalCases: totalCases ?? this.totalCases,
      evaluatedCases: evaluatedCases ?? this.evaluatedCases,
      passedCases: passedCases ?? this.passedCases,
      failedCases: failedCases ?? this.failedCases,
      errorCases: errorCases ?? this.errorCases,
      accuracy: accuracy ?? this.accuracy,
      completionRate: completionRate ?? this.completionRate,
      precision: precision ?? this.precision,
      recall: recall ?? this.recall,
      f1Score: f1Score ?? this.f1Score,
      falsePositives: falsePositives ?? this.falsePositives,
      falseNegatives: falseNegatives ?? this.falseNegatives,
      startedAt: startedAt ?? this.startedAt,
      completedAt: completedAt is _isc.UndefinedSentinel
          ? this.completedAt
          : completedAt,
    );
  }
}
