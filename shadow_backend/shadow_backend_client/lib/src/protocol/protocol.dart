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
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:shadow_backend_client/src/protocol/community/community_report.dart'
    as _i2t2gtdc;
import 'package:shadow_backend_client/src/protocol/scam/scam_scan_record.dart'
    as _i7unxroy;
import 'package:shadow_backend_client/src/protocol/testing/benchmark_run.dart'
    as _ivz9gvs4;
import 'package:shadow_backend_client/src/protocol/testing/benchmark_test_case.dart'
    as _iuitnce1;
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
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_iytgazaf.CommunityReport>,
          _isc.getType<_i788a9de.CommunityStatistics>,
          _isc.getType<_i3wz8gxu.DashboardSummary>,
          _isc.getType<_itfzqdpm.RecentScanSummary>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_ill3aa2o.ScamAnalysisException>,
          _isc.getType<_iyqm5669.ScamScanRecord>,
          _isc.getType<_i3mr2v99.BenchmarkCaseResult>,
          _isc.getType<_ilw9jisf.BenchmarkRun>,
          _isc.getType<_if4h86gr.BenchmarkRunDetails>,
          _isc.getType<_igq59exd.BenchmarkTestCase>,
          _isc.getType<_iytgazaf.CommunityReport?>,
          _isc.getType<_i788a9de.CommunityStatistics?>,
          _isc.getType<_i3wz8gxu.DashboardSummary?>,
          _isc.getType<_itfzqdpm.RecentScanSummary?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_ill3aa2o.ScamAnalysisException?>,
          _isc.getType<_iyqm5669.ScamScanRecord?>,
          _isc.getType<_i3mr2v99.BenchmarkCaseResult?>,
          _isc.getType<_ilw9jisf.BenchmarkRun?>,
          _isc.getType<_if4h86gr.BenchmarkRunDetails?>,
          _isc.getType<_igq59exd.BenchmarkTestCase?>,
          _isc.getType<Map<String, int>>,
          _isc.getType<List<_itfzqdpm.RecentScanSummary>>,
          _isc.getType<List<_iytgazaf.CommunityReport>>,
          _isc.getType<List<String>>,
          _isc.getType<List<_i3mr2v99.BenchmarkCaseResult>>,
          _isc.getType<List<_i2t2gtdc.CommunityReport>>,
          _isc.getType<List<_i7unxroy.ScamScanRecord>>,
          _isc.getType<List<_iuitnce1.BenchmarkTestCase>>,
          _isc.getType<List<_ivz9gvs4.BenchmarkRun>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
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

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _isc.getType<_iytgazaf.CommunityReport?>()) {
      return (data != null ? _iytgazaf.CommunityReport.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i788a9de.CommunityStatistics?>()) {
      return (data != null
              ? _i788a9de.CommunityStatistics.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i3wz8gxu.DashboardSummary?>()) {
      return (data != null ? _i3wz8gxu.DashboardSummary.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_itfzqdpm.RecentScanSummary?>()) {
      return (data != null ? _itfzqdpm.RecentScanSummary.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ill3aa2o.ScamAnalysisException?>()) {
      return (data != null
              ? _ill3aa2o.ScamAnalysisException.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iyqm5669.ScamScanRecord?>()) {
      return (data != null ? _iyqm5669.ScamScanRecord.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i3mr2v99.BenchmarkCaseResult?>()) {
      return (data != null
              ? _i3mr2v99.BenchmarkCaseResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ilw9jisf.BenchmarkRun?>()) {
      return (data != null ? _ilw9jisf.BenchmarkRun.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_if4h86gr.BenchmarkRunDetails?>()) {
      return (data != null
              ? _if4h86gr.BenchmarkRunDetails.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_igq59exd.BenchmarkTestCase?>()) {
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
    if (t == List<_i2t2gtdc.CommunityReport>) {
      return (data as List)
              .map((e) => deserialize<_i2t2gtdc.CommunityReport>(e))
              .toList()
          as T;
    }
    if (t == List<_i7unxroy.ScamScanRecord>) {
      return (data as List)
              .map((e) => deserialize<_i7unxroy.ScamScanRecord>(e))
              .toList()
          as T;
    }
    if (t == List<_iuitnce1.BenchmarkTestCase>) {
      return (data as List)
              .map((e) => deserialize<_iuitnce1.BenchmarkTestCase>(e))
              .toList()
          as T;
    }
    if (t == List<_ivz9gvs4.BenchmarkRun>) {
      return (data as List)
              .map((e) => deserialize<_ivz9gvs4.BenchmarkRun>(e))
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
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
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
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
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
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('shadow_backend', this);
    _iacc.Protocol().registerHostProtocol('shadow_backend', this);
  }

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
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
