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
import 'package:shadow_backend_server/src/generated/protocol.dart' as _idl5hzz6;

abstract class ScamScanRecord
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
      indicators: _idl5hzz6.Protocol().deserialize<List<String>>(
        jsonSerialization['indicators'],
      ),
      explanation: jsonSerialization['explanation'] as String,
      safetyActions: _idl5hzz6.Protocol().deserialize<List<String>>(
        jsonSerialization['safetyActions'],
      ),
      modelUsed: jsonSerialization['modelUsed'] as String,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = ScamScanRecordTable();

  static const db = ScamScanRecordRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ScamScanRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static ScamScanRecordInclude include() {
    return ScamScanRecordInclude._();
  }

  static ScamScanRecordIncludeList includeList({
    _is.WhereExpressionBuilder<ScamScanRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ScamScanRecordTable>? orderBy,
    _is.OrderByListBuilder<ScamScanRecordTable>? orderByList,
    ScamScanRecordInclude? include,
  }) {
    return ScamScanRecordIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ScamScanRecord.t),
      orderByList: orderByList?.call(ScamScanRecord.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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

class ScamScanRecordUpdateTable extends _is.UpdateTable<ScamScanRecordTable> {
  ScamScanRecordUpdateTable(super.table);

  _is.ColumnValue<String, String> userId(String? value) => _is.ColumnValue(
    table.userId,
    value,
  );

  _is.ColumnValue<String, String> scanType(String value) => _is.ColumnValue(
    table.scanType,
    value,
  );

  _is.ColumnValue<String, String> inputText(String value) => _is.ColumnValue(
    table.inputText,
    value,
  );

  _is.ColumnValue<String, String> language(String value) => _is.ColumnValue(
    table.language,
    value,
  );

  _is.ColumnValue<String, String> riskLevel(String value) => _is.ColumnValue(
    table.riskLevel,
    value,
  );

  _is.ColumnValue<String, String> scamCategory(String value) => _is.ColumnValue(
    table.scamCategory,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> indicators(List<String> value) =>
      _is.ColumnValue(
        table.indicators,
        value,
      );

  _is.ColumnValue<String, String> explanation(String value) => _is.ColumnValue(
    table.explanation,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> safetyActions(
    List<String> value,
  ) => _is.ColumnValue(
    table.safetyActions,
    value,
  );

  _is.ColumnValue<String, String> modelUsed(String value) => _is.ColumnValue(
    table.modelUsed,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class ScamScanRecordTable extends _is.Table<int?> {
  ScamScanRecordTable({super.tableRelation})
    : super(tableName: 'scam_scan_record') {
    updateTable = ScamScanRecordUpdateTable(this);
    userId = _is.ColumnString(
      'userId',
      this,
    );
    scanType = _is.ColumnString(
      'scanType',
      this,
    );
    inputText = _is.ColumnString(
      'inputText',
      this,
    );
    language = _is.ColumnString(
      'language',
      this,
    );
    riskLevel = _is.ColumnString(
      'riskLevel',
      this,
    );
    scamCategory = _is.ColumnString(
      'scamCategory',
      this,
    );
    indicators = _is.ColumnSerializable<List<String>>(
      'indicators',
      this,
    );
    explanation = _is.ColumnString(
      'explanation',
      this,
    );
    safetyActions = _is.ColumnSerializable<List<String>>(
      'safetyActions',
      this,
    );
    modelUsed = _is.ColumnString(
      'modelUsed',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final ScamScanRecordUpdateTable updateTable;

  late final _is.ColumnString userId;

  late final _is.ColumnString scanType;

  late final _is.ColumnString inputText;

  late final _is.ColumnString language;

  late final _is.ColumnString riskLevel;

  late final _is.ColumnString scamCategory;

  late final _is.ColumnSerializable<List<String>> indicators;

  late final _is.ColumnString explanation;

  late final _is.ColumnSerializable<List<String>> safetyActions;

  late final _is.ColumnString modelUsed;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    userId,
    scanType,
    inputText,
    language,
    riskLevel,
    scamCategory,
    indicators,
    explanation,
    safetyActions,
    modelUsed,
    createdAt,
  ];
}

class ScamScanRecordInclude extends _is.IncludeObject {
  ScamScanRecordInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ScamScanRecord.t;
}

class ScamScanRecordIncludeList extends _is.IncludeList {
  ScamScanRecordIncludeList._({
    _is.WhereExpressionBuilder<ScamScanRecordTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ScamScanRecord.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ScamScanRecord.t;
}

class ScamScanRecordRepository {
  const ScamScanRecordRepository._();

  /// Returns a list of [ScamScanRecord]s matching the given query parameters.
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
  Future<List<ScamScanRecord>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ScamScanRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ScamScanRecordTable>? orderBy,
    _is.OrderByListBuilder<ScamScanRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ScamScanRecord>(
      where: where?.call(ScamScanRecord.t),
      orderBy: orderBy?.call(ScamScanRecord.t),
      orderByList: orderByList?.call(ScamScanRecord.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ScamScanRecord]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ScamScanRecord.t`.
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
  _ida.Stream<List<ScamScanRecord>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ScamScanRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ScamScanRecordTable>? orderBy,
    _is.OrderByListBuilder<ScamScanRecordTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ScamScanRecord>(
      where: where?.call(ScamScanRecord.t),
      orderBy: orderBy?.call(ScamScanRecord.t),
      orderByList: orderByList?.call(ScamScanRecord.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ScamScanRecord] matching the given query parameters.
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
  Future<ScamScanRecord?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ScamScanRecordTable>? where,
    int? offset,
    _is.OrderByBuilder<ScamScanRecordTable>? orderBy,
    _is.OrderByListBuilder<ScamScanRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ScamScanRecord>(
      where: where?.call(ScamScanRecord.t),
      orderBy: orderBy?.call(ScamScanRecord.t),
      orderByList: orderByList?.call(ScamScanRecord.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ScamScanRecord] by its [id] or null if no such row exists.
  Future<ScamScanRecord?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ScamScanRecord>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ScamScanRecord]s in the list and returns the inserted rows.
  ///
  /// The returned [ScamScanRecord]s will have their `id` fields set.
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
  Future<List<ScamScanRecord>> insert(
    _is.DatabaseSession session,
    List<ScamScanRecord> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ScamScanRecord>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ScamScanRecord] and returns the inserted row.
  ///
  /// The returned [ScamScanRecord] will have its `id` field set.
  Future<ScamScanRecord> insertRow(
    _is.DatabaseSession session,
    ScamScanRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ScamScanRecord>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ScamScanRecord]s in the list and returns the resulting rows.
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
  /// The returned [ScamScanRecord]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ScamScanRecord>> upsert(
    _is.DatabaseSession session,
    List<ScamScanRecord> rows, {
    required _is.ColumnSelections<ScamScanRecordTable> conflictColumns,
    _is.ColumnSelections<ScamScanRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<ScamScanRecordTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ScamScanRecord>(
      rows,
      conflictColumns: conflictColumns(ScamScanRecord.t),
      updateColumns: updateColumns?.call(ScamScanRecord.t),
      updateWhere: updateWhere?.call(ScamScanRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ScamScanRecord] and returns the resulting row.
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
  /// The returned [ScamScanRecord] will have its `id` field set.
  Future<ScamScanRecord?> upsertRow(
    _is.DatabaseSession session,
    ScamScanRecord row, {
    required _is.ColumnSelections<ScamScanRecordTable> conflictColumns,
    _is.ColumnSelections<ScamScanRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<ScamScanRecordTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ScamScanRecord>(
      row,
      conflictColumns: conflictColumns(ScamScanRecord.t),
      updateColumns: updateColumns?.call(ScamScanRecord.t),
      updateWhere: updateWhere?.call(ScamScanRecord.t),
      transaction: transaction,
    );
  }

  /// Updates all [ScamScanRecord]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ScamScanRecord>> update(
    _is.DatabaseSession session,
    List<ScamScanRecord> rows, {
    _is.ColumnSelections<ScamScanRecordTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ScamScanRecord>(
      rows,
      columns: columns?.call(ScamScanRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ScamScanRecord]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ScamScanRecord> updateRow(
    _is.DatabaseSession session,
    ScamScanRecord row, {
    _is.ColumnSelections<ScamScanRecordTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ScamScanRecord>(
      row,
      columns: columns?.call(ScamScanRecord.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ScamScanRecord] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ScamScanRecord?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ScamScanRecordUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ScamScanRecord>(
      id,
      columnValues: columnValues(ScamScanRecord.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ScamScanRecord]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ScamScanRecord>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ScamScanRecordUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ScamScanRecordTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ScamScanRecordTable>? orderBy,
    _is.OrderByListBuilder<ScamScanRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ScamScanRecord>(
      columnValues: columnValues(ScamScanRecord.t.updateTable),
      where: where(ScamScanRecord.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ScamScanRecord.t),
      orderByList: orderByList?.call(ScamScanRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ScamScanRecord]s in the list and returns the deleted rows.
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
  Future<List<ScamScanRecord>> delete(
    _is.DatabaseSession session,
    List<ScamScanRecord> rows, {
    _is.OrderByBuilder<ScamScanRecordTable>? orderBy,
    _is.OrderByListBuilder<ScamScanRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ScamScanRecord>(
      rows,
      orderBy: orderBy?.call(ScamScanRecord.t),
      orderByList: orderByList?.call(ScamScanRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ScamScanRecord].
  Future<ScamScanRecord> deleteRow(
    _is.DatabaseSession session,
    ScamScanRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ScamScanRecord>(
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
  Future<List<ScamScanRecord>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ScamScanRecordTable> where,
    _is.OrderByBuilder<ScamScanRecordTable>? orderBy,
    _is.OrderByListBuilder<ScamScanRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ScamScanRecord>(
      where: where(ScamScanRecord.t),
      orderBy: orderBy?.call(ScamScanRecord.t),
      orderByList: orderByList?.call(ScamScanRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ScamScanRecordTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ScamScanRecord>(
      where: where?.call(ScamScanRecord.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ScamScanRecord] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ScamScanRecordTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ScamScanRecord>(
      where: where(ScamScanRecord.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
