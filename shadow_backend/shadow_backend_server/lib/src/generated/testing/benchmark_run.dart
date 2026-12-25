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
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;

abstract class BenchmarkRun
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
      startedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['startedAt'],
      ),
      completedAt: jsonSerialization['completedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['completedAt'],
            ),
    );
  }

  static final t = BenchmarkRunTable();

  static const db = BenchmarkRunRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [BenchmarkRun]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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
    DateTime? completedAt = const _is.$UndefinedDateTime(),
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

  static BenchmarkRunInclude include() {
    return BenchmarkRunInclude._();
  }

  static BenchmarkRunIncludeList includeList({
    _is.WhereExpressionBuilder<BenchmarkRunTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BenchmarkRunTable>? orderBy,
    _is.OrderByListBuilder<BenchmarkRunTable>? orderByList,
    BenchmarkRunInclude? include,
  }) {
    return BenchmarkRunIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(BenchmarkRun.t),
      orderByList: orderByList?.call(BenchmarkRun.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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
    DateTime? completedAt = const _is.$UndefinedDateTime(),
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
      completedAt: completedAt is _is.UndefinedSentinel
          ? this.completedAt
          : completedAt,
    );
  }
}

class BenchmarkRunUpdateTable extends _is.UpdateTable<BenchmarkRunTable> {
  BenchmarkRunUpdateTable(super.table);

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> modelUsed(String value) => _is.ColumnValue(
    table.modelUsed,
    value,
  );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<int, int> totalCases(int value) => _is.ColumnValue(
    table.totalCases,
    value,
  );

  _is.ColumnValue<int, int> evaluatedCases(int value) => _is.ColumnValue(
    table.evaluatedCases,
    value,
  );

  _is.ColumnValue<int, int> passedCases(int value) => _is.ColumnValue(
    table.passedCases,
    value,
  );

  _is.ColumnValue<int, int> failedCases(int value) => _is.ColumnValue(
    table.failedCases,
    value,
  );

  _is.ColumnValue<int, int> errorCases(int value) => _is.ColumnValue(
    table.errorCases,
    value,
  );

  _is.ColumnValue<double, double> accuracy(double value) => _is.ColumnValue(
    table.accuracy,
    value,
  );

  _is.ColumnValue<double, double> completionRate(double value) =>
      _is.ColumnValue(
        table.completionRate,
        value,
      );

  _is.ColumnValue<double, double> precision(double value) => _is.ColumnValue(
    table.precision,
    value,
  );

  _is.ColumnValue<double, double> recall(double value) => _is.ColumnValue(
    table.recall,
    value,
  );

  _is.ColumnValue<double, double> f1Score(double value) => _is.ColumnValue(
    table.f1Score,
    value,
  );

  _is.ColumnValue<int, int> falsePositives(int value) => _is.ColumnValue(
    table.falsePositives,
    value,
  );

  _is.ColumnValue<int, int> falseNegatives(int value) => _is.ColumnValue(
    table.falseNegatives,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> startedAt(DateTime value) =>
      _is.ColumnValue(
        table.startedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> completedAt(DateTime? value) =>
      _is.ColumnValue(
        table.completedAt,
        value,
      );
}

class BenchmarkRunTable extends _is.Table<int?> {
  BenchmarkRunTable({super.tableRelation}) : super(tableName: 'benchmark_run') {
    updateTable = BenchmarkRunUpdateTable(this);
    name = _is.ColumnString(
      'name',
      this,
    );
    modelUsed = _is.ColumnString(
      'modelUsed',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
    );
    totalCases = _is.ColumnInt(
      'totalCases',
      this,
    );
    evaluatedCases = _is.ColumnInt(
      'evaluatedCases',
      this,
      hasDefault: true,
    );
    passedCases = _is.ColumnInt(
      'passedCases',
      this,
    );
    failedCases = _is.ColumnInt(
      'failedCases',
      this,
    );
    errorCases = _is.ColumnInt(
      'errorCases',
      this,
    );
    accuracy = _is.ColumnDouble(
      'accuracy',
      this,
    );
    completionRate = _is.ColumnDouble(
      'completionRate',
      this,
      hasDefault: true,
    );
    precision = _is.ColumnDouble(
      'precision',
      this,
    );
    recall = _is.ColumnDouble(
      'recall',
      this,
    );
    f1Score = _is.ColumnDouble(
      'f1Score',
      this,
    );
    falsePositives = _is.ColumnInt(
      'falsePositives',
      this,
    );
    falseNegatives = _is.ColumnInt(
      'falseNegatives',
      this,
    );
    startedAt = _is.ColumnDateTime(
      'startedAt',
      this,
    );
    completedAt = _is.ColumnDateTime(
      'completedAt',
      this,
    );
  }

  late final BenchmarkRunUpdateTable updateTable;

  late final _is.ColumnString name;

  late final _is.ColumnString modelUsed;

  late final _is.ColumnString status;

  late final _is.ColumnInt totalCases;

  late final _is.ColumnInt evaluatedCases;

  late final _is.ColumnInt passedCases;

  late final _is.ColumnInt failedCases;

  late final _is.ColumnInt errorCases;

  late final _is.ColumnDouble accuracy;

  late final _is.ColumnDouble completionRate;

  late final _is.ColumnDouble precision;

  late final _is.ColumnDouble recall;

  late final _is.ColumnDouble f1Score;

  late final _is.ColumnInt falsePositives;

  late final _is.ColumnInt falseNegatives;

  late final _is.ColumnDateTime startedAt;

  late final _is.ColumnDateTime completedAt;

  @override
  List<_is.Column> get columns => [
    id,
    name,
    modelUsed,
    status,
    totalCases,
    evaluatedCases,
    passedCases,
    failedCases,
    errorCases,
    accuracy,
    completionRate,
    precision,
    recall,
    f1Score,
    falsePositives,
    falseNegatives,
    startedAt,
    completedAt,
  ];
}

class BenchmarkRunInclude extends _is.IncludeObject {
  BenchmarkRunInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => BenchmarkRun.t;
}

class BenchmarkRunIncludeList extends _is.IncludeList {
  BenchmarkRunIncludeList._({
    _is.WhereExpressionBuilder<BenchmarkRunTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(BenchmarkRun.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => BenchmarkRun.t;
}

class BenchmarkRunRepository {
  const BenchmarkRunRepository._();

  /// Returns a list of [BenchmarkRun]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<BenchmarkRun>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BenchmarkRunTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BenchmarkRunTable>? orderBy,
    _is.OrderByListBuilder<BenchmarkRunTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<BenchmarkRun>(
      where: where?.call(BenchmarkRun.t),
      orderBy: orderBy?.call(BenchmarkRun.t),
      orderByList: orderByList?.call(BenchmarkRun.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [BenchmarkRun]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `BenchmarkRun.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<BenchmarkRun>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BenchmarkRunTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BenchmarkRunTable>? orderBy,
    _is.OrderByListBuilder<BenchmarkRunTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<BenchmarkRun>(
      where: where?.call(BenchmarkRun.t),
      orderBy: orderBy?.call(BenchmarkRun.t),
      orderByList: orderByList?.call(BenchmarkRun.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [BenchmarkRun] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<BenchmarkRun?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BenchmarkRunTable>? where,
    int? offset,
    _is.OrderByBuilder<BenchmarkRunTable>? orderBy,
    _is.OrderByListBuilder<BenchmarkRunTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<BenchmarkRun>(
      where: where?.call(BenchmarkRun.t),
      orderBy: orderBy?.call(BenchmarkRun.t),
      orderByList: orderByList?.call(BenchmarkRun.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [BenchmarkRun] by its [id] or null if no such row exists.
  Future<BenchmarkRun?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<BenchmarkRun>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [BenchmarkRun]s in the list and returns the inserted rows.
  ///
  /// The returned [BenchmarkRun]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<BenchmarkRun>> insert(
    _is.DatabaseSession session,
    List<BenchmarkRun> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<BenchmarkRun>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [BenchmarkRun] and returns the inserted row.
  ///
  /// The returned [BenchmarkRun] will have its `id` field set.
  Future<BenchmarkRun> insertRow(
    _is.DatabaseSession session,
    BenchmarkRun row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<BenchmarkRun>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [BenchmarkRun]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [BenchmarkRun]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<BenchmarkRun>> upsert(
    _is.DatabaseSession session,
    List<BenchmarkRun> rows, {
    required _is.ColumnSelections<BenchmarkRunTable> conflictColumns,
    _is.ColumnSelections<BenchmarkRunTable>? updateColumns,
    _is.WhereExpressionBuilder<BenchmarkRunTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<BenchmarkRun>(
      rows,
      conflictColumns: conflictColumns(BenchmarkRun.t),
      updateColumns: updateColumns?.call(BenchmarkRun.t),
      updateWhere: updateWhere?.call(BenchmarkRun.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [BenchmarkRun] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [BenchmarkRun] will have its `id` field set.
  Future<BenchmarkRun?> upsertRow(
    _is.DatabaseSession session,
    BenchmarkRun row, {
    required _is.ColumnSelections<BenchmarkRunTable> conflictColumns,
    _is.ColumnSelections<BenchmarkRunTable>? updateColumns,
    _is.WhereExpressionBuilder<BenchmarkRunTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<BenchmarkRun>(
      row,
      conflictColumns: conflictColumns(BenchmarkRun.t),
      updateColumns: updateColumns?.call(BenchmarkRun.t),
      updateWhere: updateWhere?.call(BenchmarkRun.t),
      transaction: transaction,
    );
  }

  /// Updates all [BenchmarkRun]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<BenchmarkRun>> update(
    _is.DatabaseSession session,
    List<BenchmarkRun> rows, {
    _is.ColumnSelections<BenchmarkRunTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<BenchmarkRun>(
      rows,
      columns: columns?.call(BenchmarkRun.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [BenchmarkRun]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<BenchmarkRun> updateRow(
    _is.DatabaseSession session,
    BenchmarkRun row, {
    _is.ColumnSelections<BenchmarkRunTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<BenchmarkRun>(
      row,
      columns: columns?.call(BenchmarkRun.t),
      transaction: transaction,
    );
  }

  /// Updates a single [BenchmarkRun] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<BenchmarkRun?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<BenchmarkRunUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<BenchmarkRun>(
      id,
      columnValues: columnValues(BenchmarkRun.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [BenchmarkRun]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<BenchmarkRun>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<BenchmarkRunUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<BenchmarkRunTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BenchmarkRunTable>? orderBy,
    _is.OrderByListBuilder<BenchmarkRunTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<BenchmarkRun>(
      columnValues: columnValues(BenchmarkRun.t.updateTable),
      where: where(BenchmarkRun.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(BenchmarkRun.t),
      orderByList: orderByList?.call(BenchmarkRun.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [BenchmarkRun]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<BenchmarkRun>> delete(
    _is.DatabaseSession session,
    List<BenchmarkRun> rows, {
    _is.OrderByBuilder<BenchmarkRunTable>? orderBy,
    _is.OrderByListBuilder<BenchmarkRunTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<BenchmarkRun>(
      rows,
      orderBy: orderBy?.call(BenchmarkRun.t),
      orderByList: orderByList?.call(BenchmarkRun.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [BenchmarkRun].
  Future<BenchmarkRun> deleteRow(
    _is.DatabaseSession session,
    BenchmarkRun row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<BenchmarkRun>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<BenchmarkRun>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<BenchmarkRunTable> where,
    _is.OrderByBuilder<BenchmarkRunTable>? orderBy,
    _is.OrderByListBuilder<BenchmarkRunTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<BenchmarkRun>(
      where: where(BenchmarkRun.t),
      orderBy: orderBy?.call(BenchmarkRun.t),
      orderByList: orderByList?.call(BenchmarkRun.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BenchmarkRunTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<BenchmarkRun>(
      where: where?.call(BenchmarkRun.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [BenchmarkRun] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<BenchmarkRunTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<BenchmarkRun>(
      where: where(BenchmarkRun.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
