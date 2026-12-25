/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'package:shadow_backend_server/src/generated/community/community_report.dart'
    as _ibcc1ng3;
import 'package:shadow_backend_server/src/generated/scam/scam_scan_record.dart'
    as _i7t32cbo;
import 'package:shadow_backend_server/src/generated/testing/benchmark_run.dart'
    as _i72cycgb;
import 'package:shadow_backend_server/src/generated/testing/benchmark_test_case.dart'
    as _i2qxb9gc;
import 'community/community_report.dart' as _iytgazaf;
import 'community/community_statistics.dart' as _i788a9de;
import 'dashboard/dashboard_summary.dart' as _i3wz8gxu;
import 'dashboard/recent_scan_summary.dart' as _itfzqdpm;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'scam/scam_analysis_exception.dart' as _ill3aa2o;
import 'scam/scam_scan_record.dart' as _iyqm5669;
import 'testing/benchmark_case_result.dart' as _i3mr2v99;
import 'testing/benchmark_run.dart' as _ilw9jisf;
import 'testing/benchmark_run_details.dart' as _if4h86gr;
import 'testing/benchmark_test_case.dart' as _igq59exd;
export 'community/community_report.dart';
export 'community/community_statistics.dart';
export 'dashboard/dashboard_summary.dart';
export 'dashboard/recent_scan_summary.dart';
export 'greetings/greeting.dart';
export 'scam/scam_analysis_exception.dart';
export 'scam/scam_scan_record.dart';
export 'testing/benchmark_case_result.dart';
export 'testing/benchmark_run.dart';
export 'testing/benchmark_run_details.dart';
export 'testing/benchmark_test_case.dart';

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_iytgazaf.CommunityReport>,
          _is.getType<_i788a9de.CommunityStatistics>,
          _is.getType<_i3wz8gxu.DashboardSummary>,
          _is.getType<_itfzqdpm.RecentScanSummary>,
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_ill3aa2o.ScamAnalysisException>,
          _is.getType<_iyqm5669.ScamScanRecord>,
          _is.getType<_i3mr2v99.BenchmarkCaseResult>,
          _is.getType<_ilw9jisf.BenchmarkRun>,
          _is.getType<_if4h86gr.BenchmarkRunDetails>,
          _is.getType<_igq59exd.BenchmarkTestCase>,
          _is.getType<_iytgazaf.CommunityReport?>,
          _is.getType<_i788a9de.CommunityStatistics?>,
          _is.getType<_i3wz8gxu.DashboardSummary?>,
          _is.getType<_itfzqdpm.RecentScanSummary?>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<_ill3aa2o.ScamAnalysisException?>,
          _is.getType<_iyqm5669.ScamScanRecord?>,
          _is.getType<_i3mr2v99.BenchmarkCaseResult?>,
          _is.getType<_ilw9jisf.BenchmarkRun?>,
          _is.getType<_if4h86gr.BenchmarkRunDetails?>,
          _is.getType<_igq59exd.BenchmarkTestCase?>,
          _is.getType<Map<String, int>>,
          _is.getType<List<_itfzqdpm.RecentScanSummary>>,
          _is.getType<List<_iytgazaf.CommunityReport>>,
          _is.getType<List<String>>,
          _is.getType<List<_i3mr2v99.BenchmarkCaseResult>>,
          _is.getType<List<_ibcc1ng3.CommunityReport>>,
          _is.getType<List<_i7t32cbo.ScamScanRecord>>,
          _is.getType<List<_i2qxb9gc.BenchmarkTestCase>>,
          _is.getType<List<_i72cycgb.BenchmarkRun>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
        ],
        classNames: const [
          'CommunityReport',
          'CommunityStatistics',
          'DashboardSummary',
          'RecentScanSummary',
          'Greeting',
          'ScamAnalysisException',
          'ScamScanRecord',
          'BenchmarkCaseResult',
          'BenchmarkRun',
          'BenchmarkRunDetails',
          'BenchmarkTestCase',
        ],
      );

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'benchmark_case_result',
      dartName: 'BenchmarkCaseResult',
      schema: 'public',
      module: 'shadow_backend',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'runId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'caseCode',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'scanType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'language',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'inputText',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'expectedRiskLevel',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'actualRiskLevel',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'expectedCategory',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'actualCategory',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'passed',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'latencyMs',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'errorMessage',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'benchmark_case_result_fk_0',
          columns: ['runId'],
          referenceTable: 'benchmark_run',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'benchmark_case_run_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'runId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'benchmark_run',
      dartName: 'BenchmarkRun',
      schema: 'public',
      module: 'shadow_backend',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'modelUsed',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'totalCases',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'evaluatedCases',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'passedCases',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'failedCases',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'errorCases',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'accuracy',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'completionRate',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0.0',
        ),
        _isp.ColumnDefinition(
          name: 'precision',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'recall',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'f1Score',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'falsePositives',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'falseNegatives',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'startedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'completedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'benchmark_run_started_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'startedAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'community_report',
      dartName: 'CommunityReport',
      schema: 'public',
      module: 'shadow_backend',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'reportTitle',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'scamType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'suspiciousContent',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'platform',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'language',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'riskLevel',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'community_report_created_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'community_report_type_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scamType',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'scam_scan_record',
      dartName: 'ScamScanRecord',
      schema: 'public',
      module: 'shadow_backend',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'scanType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'inputText',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'language',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'riskLevel',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'scamCategory',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'indicators',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'explanation',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'safetyActions',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'modelUsed',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'scam_scan_created_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'scam_scan_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _iytgazaf.CommunityReport) {
      return _iytgazaf.CommunityReport.fromJson(data) as T;
    }
    if (t == _i788a9de.CommunityStatistics) {
      return _i788a9de.CommunityStatistics.fromJson(data) as T;
    }
    if (t == _i3wz8gxu.DashboardSummary) {
      return _i3wz8gxu.DashboardSummary.fromJson(data) as T;
    }
    if (t == _itfzqdpm.RecentScanSummary) {
      return _itfzqdpm.RecentScanSummary.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _ill3aa2o.ScamAnalysisException) {
      return _ill3aa2o.ScamAnalysisException.fromJson(data) as T;
    }
    if (t == _iyqm5669.ScamScanRecord) {
      return _iyqm5669.ScamScanRecord.fromJson(data) as T;
    }
    if (t == _i3mr2v99.BenchmarkCaseResult) {
      return _i3mr2v99.BenchmarkCaseResult.fromJson(data) as T;
    }
    if (t == _ilw9jisf.BenchmarkRun) {
      return _ilw9jisf.BenchmarkRun.fromJson(data) as T;
    }
    if (t == _if4h86gr.BenchmarkRunDetails) {
      return _if4h86gr.BenchmarkRunDetails.fromJson(data) as T;
    }
    if (t == _igq59exd.BenchmarkTestCase) {
      return _igq59exd.BenchmarkTestCase.fromJson(data) as T;
    }
    if (t == _is.getType<_iytgazaf.CommunityReport?>()) {
      return (data != null ? _iytgazaf.CommunityReport.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i788a9de.CommunityStatistics?>()) {
      return (data != null
              ? _i788a9de.CommunityStatistics.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i3wz8gxu.DashboardSummary?>()) {
      return (data != null ? _i3wz8gxu.DashboardSummary.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_itfzqdpm.RecentScanSummary?>()) {
      return (data != null ? _itfzqdpm.RecentScanSummary.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ill3aa2o.ScamAnalysisException?>()) {
      return (data != null
              ? _ill3aa2o.ScamAnalysisException.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iyqm5669.ScamScanRecord?>()) {
      return (data != null ? _iyqm5669.ScamScanRecord.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i3mr2v99.BenchmarkCaseResult?>()) {
      return (data != null
              ? _i3mr2v99.BenchmarkCaseResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ilw9jisf.BenchmarkRun?>()) {
      return (data != null ? _ilw9jisf.BenchmarkRun.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_if4h86gr.BenchmarkRunDetails?>()) {
      return (data != null
              ? _if4h86gr.BenchmarkRunDetails.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_igq59exd.BenchmarkTestCase?>()) {
      return (data != null ? _igq59exd.BenchmarkTestCase.fromJson(data) : null)
          as T;
    }
    if (t == Map<String, int>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<int>(v)),
          )
          as T;
    }
    if (t == List<_itfzqdpm.RecentScanSummary>) {
      return (data as List)
              .map((e) => deserialize<_itfzqdpm.RecentScanSummary>(e))
              .toList()
          as T;
    }
    if (t == List<_iytgazaf.CommunityReport>) {
      return (data as List)
              .map((e) => deserialize<_iytgazaf.CommunityReport>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_i3mr2v99.BenchmarkCaseResult>) {
      return (data as List)
              .map((e) => deserialize<_i3mr2v99.BenchmarkCaseResult>(e))
              .toList()
          as T;
    }
    if (t == List<_ibcc1ng3.CommunityReport>) {
      return (data as List)
              .map((e) => deserialize<_ibcc1ng3.CommunityReport>(e))
              .toList()
          as T;
    }
    if (t == List<_i7t32cbo.ScamScanRecord>) {
      return (data as List)
              .map((e) => deserialize<_i7t32cbo.ScamScanRecord>(e))
              .toList()
          as T;
    }
    if (t == List<_i2qxb9gc.BenchmarkTestCase>) {
      return (data as List)
              .map((e) => deserialize<_i2qxb9gc.BenchmarkTestCase>(e))
              .toList()
          as T;
    }
    if (t == List<_i72cycgb.BenchmarkRun>) {
      return (data as List)
              .map((e) => deserialize<_i72cycgb.BenchmarkRun>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _is.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _iytgazaf.CommunityReport => 'CommunityReport',
      _i788a9de.CommunityStatistics => 'CommunityStatistics',
      _i3wz8gxu.DashboardSummary => 'DashboardSummary',
      _itfzqdpm.RecentScanSummary => 'RecentScanSummary',
      _izw8z7ou.Greeting => 'Greeting',
      _ill3aa2o.ScamAnalysisException => 'ScamAnalysisException',
      _iyqm5669.ScamScanRecord => 'ScamScanRecord',
      _i3mr2v99.BenchmarkCaseResult => 'BenchmarkCaseResult',
      _ilw9jisf.BenchmarkRun => 'BenchmarkRun',
      _if4h86gr.BenchmarkRunDetails => 'BenchmarkRunDetails',
      _igq59exd.BenchmarkTestCase => 'BenchmarkTestCase',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst(
        'shadow_backend.',
        '',
      );
    }

    switch (data) {
      case _iytgazaf.CommunityReport():
        return 'CommunityReport';
      case _i788a9de.CommunityStatistics():
        return 'CommunityStatistics';
      case _i3wz8gxu.DashboardSummary():
        return 'DashboardSummary';
      case _itfzqdpm.RecentScanSummary():
        return 'RecentScanSummary';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _ill3aa2o.ScamAnalysisException():
        return 'ScamAnalysisException';
      case _iyqm5669.ScamScanRecord():
        return 'ScamScanRecord';
      case _i3mr2v99.BenchmarkCaseResult():
        return 'BenchmarkCaseResult';
      case _ilw9jisf.BenchmarkRun():
        return 'BenchmarkRun';
      case _if4h86gr.BenchmarkRunDetails():
        return 'BenchmarkRunDetails';
      case _igq59exd.BenchmarkTestCase():
        return 'BenchmarkTestCase';
    }
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'CommunityReport') {
      return deserialize<_iytgazaf.CommunityReport>(data['data']);
    }
    if (dataClassName == 'CommunityStatistics') {
      return deserialize<_i788a9de.CommunityStatistics>(data['data']);
    }
    if (dataClassName == 'DashboardSummary') {
      return deserialize<_i3wz8gxu.DashboardSummary>(data['data']);
    }
    if (dataClassName == 'RecentScanSummary') {
      return deserialize<_itfzqdpm.RecentScanSummary>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'ScamAnalysisException') {
      return deserialize<_ill3aa2o.ScamAnalysisException>(data['data']);
    }
    if (dataClassName == 'ScamScanRecord') {
      return deserialize<_iyqm5669.ScamScanRecord>(data['data']);
    }
    if (dataClassName == 'BenchmarkCaseResult') {
      return deserialize<_i3mr2v99.BenchmarkCaseResult>(data['data']);
    }
    if (dataClassName == 'BenchmarkRun') {
      return deserialize<_ilw9jisf.BenchmarkRun>(data['data']);
    }
    if (dataClassName == 'BenchmarkRunDetails') {
      return deserialize<_if4h86gr.BenchmarkRunDetails>(data['data']);
    }
    if (dataClassName == 'BenchmarkTestCase') {
      return deserialize<_igq59exd.BenchmarkTestCase>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('shadow_backend', this);
    _iacs.Protocol().registerHostProtocol('shadow_backend', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _iytgazaf.CommunityReport:
        return _iytgazaf.CommunityReport.t;
      case _iyqm5669.ScamScanRecord:
        return _iyqm5669.ScamScanRecord.t;
      case _i3mr2v99.BenchmarkCaseResult:
        return _i3mr2v99.BenchmarkCaseResult.t;
      case _ilw9jisf.BenchmarkRun:
        return _ilw9jisf.BenchmarkRun.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

  @override
  String getModuleName() => 'shadow_backend';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
