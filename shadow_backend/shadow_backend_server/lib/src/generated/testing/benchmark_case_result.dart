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

abstract class BenchmarkCaseResult
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
      passed: _is.BoolJsonExtension.fromJson(jsonSerialization['passed']),
      latencyMs: jsonSerialization['latencyMs'] as int,
      errorMessage: jsonSerialization['errorMessage'] as String?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = BenchmarkCaseResultTable();

  static const db = BenchmarkCaseResultRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [BenchmarkCaseResult]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static BenchmarkCaseResultInclude include() {
    return BenchmarkCaseResultInclude._();
  }

  static BenchmarkCaseResultIncludeList includeList({
    _is.WhereExpressionBuilder<BenchmarkCaseResultTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BenchmarkCaseResultTable>? orderBy,
    _is.OrderByListBuilder<BenchmarkCaseResultTable>? orderByList,
    BenchmarkCaseResultInclude? include,
  }) {
    return BenchmarkCaseResultIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(BenchmarkCaseResult.t),
      orderByList: orderByList?.call(BenchmarkCaseResult.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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

class BenchmarkCaseResultUpdateTable
    extends _is.UpdateTable<BenchmarkCaseResultTable> {
  BenchmarkCaseResultUpdateTable(super.table);

  _is.ColumnValue<int, int> runId(int value) => _is.ColumnValue(
    table.runId,
    value,
  );

  _is.ColumnValue<String, String> caseCode(String value) => _is.ColumnValue(
    table.caseCode,
    value,
  );

  _is.ColumnValue<String, String> scanType(String value) => _is.ColumnValue(
    table.scanType,
    value,
  );

  _is.ColumnValue<String, String> language(String value) => _is.ColumnValue(
    table.language,
    value,
  );

  _is.ColumnValue<String, String> inputText(String value) => _is.ColumnValue(
    table.inputText,
    value,
  );

  _is.ColumnValue<String, String> expectedRiskLevel(String value) =>
      _is.ColumnValue(
        table.expectedRiskLevel,
        value,
      );

  _is.ColumnValue<String, String> actualRiskLevel(String? value) =>
      _is.ColumnValue(
        table.actualRiskLevel,
        value,
      );

  _is.ColumnValue<String, String> expectedCategory(String value) =>
      _is.ColumnValue(
        table.expectedCategory,
        value,
      );

  _is.ColumnValue<String, String> actualCategory(String? value) =>
      _is.ColumnValue(
        table.actualCategory,
        value,
      );

  _is.ColumnValue<bool, bool> passed(bool value) => _is.ColumnValue(
    table.passed,
    value,
  );

  _is.ColumnValue<int, int> latencyMs(int value) => _is.ColumnValue(
    table.latencyMs,
    value,
  );

  _is.ColumnValue<String, String> errorMessage(String? value) =>
      _is.ColumnValue(
        table.errorMessage,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class BenchmarkCaseResultTable extends _is.Table<int?> {
  BenchmarkCaseResultTable({super.tableRelation})
    : super(tableName: 'benchmark_case_result') {
    updateTable = BenchmarkCaseResultUpdateTable(this);
    runId = _is.ColumnInt(
      'runId',
      this,
    );
    caseCode = _is.ColumnString(
      'caseCode',
      this,
    );
    scanType = _is.ColumnString(
      'scanType',
      this,
    );
    language = _is.ColumnString(
      'language',
      this,
    );
    inputText = _is.ColumnString(
      'inputText',
      this,
    );
    expectedRiskLevel = _is.ColumnString(
      'expectedRiskLevel',
      this,
    );
    actualRiskLevel = _is.ColumnString(
      'actualRiskLevel',
      this,
    );
    expectedCategory = _is.ColumnString(
      'expectedCategory',
      this,
    );
    actualCategory = _is.ColumnString(
      'actualCategory',
      this,
    );
    passed = _is.ColumnBool(
      'passed',
      this,
    );
    latencyMs = _is.ColumnInt(
      'latencyMs',
      this,
    );
    errorMessage = _is.ColumnString(
      'errorMessage',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final BenchmarkCaseResultUpdateTable updateTable;

  late final _is.ColumnInt runId;

  late final _is.ColumnString caseCode;

  late final _is.ColumnString scanType;

  late final _is.ColumnString language;

  late final _is.ColumnString inputText;

  late final _is.ColumnString expectedRiskLevel;

  late final _is.ColumnString actualRiskLevel;

  late final _is.ColumnString expectedCategory;

  late final _is.ColumnString actualCategory;

  late final _is.ColumnBool passed;

  late final _is.ColumnInt latencyMs;

  late final _is.ColumnString errorMessage;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    runId,
    caseCode,
    scanType,
    language,
    inputText,
    expectedRiskLevel,
    actualRiskLevel,
    expectedCategory,
    actualCategory,
    passed,
    latencyMs,
    errorMessage,
    createdAt,
  ];
}

class BenchmarkCaseResultInclude extends _is.IncludeObject {
  BenchmarkCaseResultInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => BenchmarkCaseResult.t;
}

class BenchmarkCaseResultIncludeList extends _is.IncludeList {
  BenchmarkCaseResultIncludeList._({
    _is.WhereExpressionBuilder<BenchmarkCaseResultTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(BenchmarkCaseResult.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => BenchmarkCaseResult.t;
}

class BenchmarkCaseResultRepository {
  const BenchmarkCaseResultRepository._();

  /// Returns a list of [BenchmarkCaseResult]s matching the given query parameters.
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
  Future<List<BenchmarkCaseResult>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BenchmarkCaseResultTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BenchmarkCaseResultTable>? orderBy,
    _is.OrderByListBuilder<BenchmarkCaseResultTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<BenchmarkCaseResult>(
      where: where?.call(BenchmarkCaseResult.t),
      orderBy: orderBy?.call(BenchmarkCaseResult.t),
      orderByList: orderByList?.call(BenchmarkCaseResult.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [BenchmarkCaseResult]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `BenchmarkCaseResult.t`.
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
  _ida.Stream<List<BenchmarkCaseResult>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BenchmarkCaseResultTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BenchmarkCaseResultTable>? orderBy,
    _is.OrderByListBuilder<BenchmarkCaseResultTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<BenchmarkCaseResult>(
      where: where?.call(BenchmarkCaseResult.t),
      orderBy: orderBy?.call(BenchmarkCaseResult.t),
      orderByList: orderByList?.call(BenchmarkCaseResult.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [BenchmarkCaseResult] matching the given query parameters.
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
  Future<BenchmarkCaseResult?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BenchmarkCaseResultTable>? where,
    int? offset,
    _is.OrderByBuilder<BenchmarkCaseResultTable>? orderBy,
    _is.OrderByListBuilder<BenchmarkCaseResultTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<BenchmarkCaseResult>(
      where: where?.call(BenchmarkCaseResult.t),
      orderBy: orderBy?.call(BenchmarkCaseResult.t),
      orderByList: orderByList?.call(BenchmarkCaseResult.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [BenchmarkCaseResult] by its [id] or null if no such row exists.
  Future<BenchmarkCaseResult?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<BenchmarkCaseResult>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [BenchmarkCaseResult]s in the list and returns the inserted rows.
  ///
  /// The returned [BenchmarkCaseResult]s will have their `id` fields set.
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
  Future<List<BenchmarkCaseResult>> insert(
    _is.DatabaseSession session,
    List<BenchmarkCaseResult> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<BenchmarkCaseResult>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [BenchmarkCaseResult] and returns the inserted row.
  ///
  /// The returned [BenchmarkCaseResult] will have its `id` field set.
  Future<BenchmarkCaseResult> insertRow(
    _is.DatabaseSession session,
    BenchmarkCaseResult row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<BenchmarkCaseResult>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [BenchmarkCaseResult]s in the list and returns the resulting rows.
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
  /// The returned [BenchmarkCaseResult]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<BenchmarkCaseResult>> upsert(
    _is.DatabaseSession session,
    List<BenchmarkCaseResult> rows, {
    required _is.ColumnSelections<BenchmarkCaseResultTable> conflictColumns,
    _is.ColumnSelections<BenchmarkCaseResultTable>? updateColumns,
    _is.WhereExpressionBuilder<BenchmarkCaseResultTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<BenchmarkCaseResult>(
      rows,
      conflictColumns: conflictColumns(BenchmarkCaseResult.t),
      updateColumns: updateColumns?.call(BenchmarkCaseResult.t),
      updateWhere: updateWhere?.call(BenchmarkCaseResult.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [BenchmarkCaseResult] and returns the resulting row.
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
  /// The returned [BenchmarkCaseResult] will have its `id` field set.
  Future<BenchmarkCaseResult?> upsertRow(
    _is.DatabaseSession session,
    BenchmarkCaseResult row, {
    required _is.ColumnSelections<BenchmarkCaseResultTable> conflictColumns,
    _is.ColumnSelections<BenchmarkCaseResultTable>? updateColumns,
    _is.WhereExpressionBuilder<BenchmarkCaseResultTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<BenchmarkCaseResult>(
      row,
      conflictColumns: conflictColumns(BenchmarkCaseResult.t),
      updateColumns: updateColumns?.call(BenchmarkCaseResult.t),
      updateWhere: updateWhere?.call(BenchmarkCaseResult.t),
      transaction: transaction,
    );
  }

  /// Updates all [BenchmarkCaseResult]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<BenchmarkCaseResult>> update(
    _is.DatabaseSession session,
    List<BenchmarkCaseResult> rows, {
    _is.ColumnSelections<BenchmarkCaseResultTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<BenchmarkCaseResult>(
      rows,
      columns: columns?.call(BenchmarkCaseResult.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [BenchmarkCaseResult]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<BenchmarkCaseResult> updateRow(
    _is.DatabaseSession session,
    BenchmarkCaseResult row, {
    _is.ColumnSelections<BenchmarkCaseResultTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<BenchmarkCaseResult>(
      row,
      columns: columns?.call(BenchmarkCaseResult.t),
      transaction: transaction,
    );
  }

  /// Updates a single [BenchmarkCaseResult] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<BenchmarkCaseResult?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<BenchmarkCaseResultUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<BenchmarkCaseResult>(
      id,
      columnValues: columnValues(BenchmarkCaseResult.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [BenchmarkCaseResult]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<BenchmarkCaseResult>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<BenchmarkCaseResultUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<BenchmarkCaseResultTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BenchmarkCaseResultTable>? orderBy,
    _is.OrderByListBuilder<BenchmarkCaseResultTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<BenchmarkCaseResult>(
      columnValues: columnValues(BenchmarkCaseResult.t.updateTable),
      where: where(BenchmarkCaseResult.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(BenchmarkCaseResult.t),
      orderByList: orderByList?.call(BenchmarkCaseResult.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [BenchmarkCaseResult]s in the list and returns the deleted rows.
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
  Future<List<BenchmarkCaseResult>> delete(
    _is.DatabaseSession session,
    List<BenchmarkCaseResult> rows, {
    _is.OrderByBuilder<BenchmarkCaseResultTable>? orderBy,
    _is.OrderByListBuilder<BenchmarkCaseResultTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<BenchmarkCaseResult>(
      rows,
      orderBy: orderBy?.call(BenchmarkCaseResult.t),
      orderByList: orderByList?.call(BenchmarkCaseResult.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [BenchmarkCaseResult].
  Future<BenchmarkCaseResult> deleteRow(
    _is.DatabaseSession session,
    BenchmarkCaseResult row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<BenchmarkCaseResult>(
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
  Future<List<BenchmarkCaseResult>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<BenchmarkCaseResultTable> where,
    _is.OrderByBuilder<BenchmarkCaseResultTable>? orderBy,
    _is.OrderByListBuilder<BenchmarkCaseResultTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<BenchmarkCaseResult>(
      where: where(BenchmarkCaseResult.t),
      orderBy: orderBy?.call(BenchmarkCaseResult.t),
      orderByList: orderByList?.call(BenchmarkCaseResult.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BenchmarkCaseResultTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<BenchmarkCaseResult>(
      where: where?.call(BenchmarkCaseResult.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [BenchmarkCaseResult] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<BenchmarkCaseResultTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<BenchmarkCaseResult>(
      where: where(BenchmarkCaseResult.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
