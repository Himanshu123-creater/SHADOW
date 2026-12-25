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
import '../community/community_report.dart' as _iuyj8wpo;
import '../dashboard/recent_scan_summary.dart' as _iu38h6fa;
import '../testing/benchmark_run.dart' as _i1yewmlc;

abstract class DashboardSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DashboardSummary._({
    required this.totalScans,
    required this.highRiskScans,
    required this.mediumRiskScans,
    required this.lowRiskScans,
    required this.messageScans,
    required this.linkScans,
    required this.totalCommunityReports,
    required this.totalBenchmarkRuns,
    this.latestBenchmarkRun,
    required this.recentScans,
    required this.recentReports,
  });

  factory DashboardSummary({
    required int totalScans,
    required int highRiskScans,
    required int mediumRiskScans,
    required int lowRiskScans,
    required int messageScans,
    required int linkScans,
    required int totalCommunityReports,
    required int totalBenchmarkRuns,
    _i1yewmlc.BenchmarkRun? latestBenchmarkRun,
    required List<_iu38h6fa.RecentScanSummary> recentScans,
    required List<_iuyj8wpo.CommunityReport> recentReports,
  }) = _DashboardSummaryImpl;

  factory DashboardSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return DashboardSummary(
      totalScans: jsonSerialization['totalScans'] as int,
      highRiskScans: jsonSerialization['highRiskScans'] as int,
      mediumRiskScans: jsonSerialization['mediumRiskScans'] as int,
      lowRiskScans: jsonSerialization['lowRiskScans'] as int,
      messageScans: jsonSerialization['messageScans'] as int,
      linkScans: jsonSerialization['linkScans'] as int,
      totalCommunityReports: jsonSerialization['totalCommunityReports'] as int,
      totalBenchmarkRuns: jsonSerialization['totalBenchmarkRuns'] as int,
      latestBenchmarkRun: jsonSerialization['latestBenchmarkRun'] == null
          ? null
          : _i0kwx8to.Protocol().deserialize<_i1yewmlc.BenchmarkRun>(
              jsonSerialization['latestBenchmarkRun'],
            ),
      recentScans: _i0kwx8to.Protocol()
          .deserialize<List<_iu38h6fa.RecentScanSummary>>(
            jsonSerialization['recentScans'],
          ),
      recentReports: _i0kwx8to.Protocol()
          .deserialize<List<_iuyj8wpo.CommunityReport>>(
            jsonSerialization['recentReports'],
          ),
    );
  }

  int totalScans;

  int highRiskScans;

  int mediumRiskScans;

  int lowRiskScans;

  int messageScans;

  int linkScans;

  int totalCommunityReports;

  int totalBenchmarkRuns;

  _i1yewmlc.BenchmarkRun? latestBenchmarkRun;

  List<_iu38h6fa.RecentScanSummary> recentScans;

  List<_iuyj8wpo.CommunityReport> recentReports;

  /// Returns a shallow copy of this [DashboardSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DashboardSummary copyWith({
    int? totalScans,
    int? highRiskScans,
    int? mediumRiskScans,
    int? lowRiskScans,
    int? messageScans,
    int? linkScans,
    int? totalCommunityReports,
    int? totalBenchmarkRuns,
    _i1yewmlc.BenchmarkRun? latestBenchmarkRun =
        const _UndefinedDashboardSummary$latestBenchmarkRun(),
    List<_iu38h6fa.RecentScanSummary>? recentScans,
    List<_iuyj8wpo.CommunityReport>? recentReports,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DashboardSummary',
      'totalScans': totalScans,
      'highRiskScans': highRiskScans,
      'mediumRiskScans': mediumRiskScans,
      'lowRiskScans': lowRiskScans,
      'messageScans': messageScans,
      'linkScans': linkScans,
      'totalCommunityReports': totalCommunityReports,
      'totalBenchmarkRuns': totalBenchmarkRuns,
      if (latestBenchmarkRun != null)
        'latestBenchmarkRun': latestBenchmarkRun?.toJson(),
      'recentScans': recentScans.toJson(valueToJson: (v) => v.toJson()),
      'recentReports': recentReports.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DashboardSummary',
      'totalScans': totalScans,
      'highRiskScans': highRiskScans,
      'mediumRiskScans': mediumRiskScans,
      'lowRiskScans': lowRiskScans,
      'messageScans': messageScans,
      'linkScans': linkScans,
      'totalCommunityReports': totalCommunityReports,
      'totalBenchmarkRuns': totalBenchmarkRuns,
      if (latestBenchmarkRun != null)
        'latestBenchmarkRun': latestBenchmarkRun?.toJsonForProtocol(),
      'recentScans': recentScans.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'recentReports': recentReports.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UndefinedDashboardSummary$latestBenchmarkRun
    extends _isc.UndefinedSentinel
    implements _i1yewmlc.BenchmarkRun {
  const _UndefinedDashboardSummary$latestBenchmarkRun();
}

class _DashboardSummaryImpl extends DashboardSummary {
  _DashboardSummaryImpl({
    required int totalScans,
    required int highRiskScans,
    required int mediumRiskScans,
    required int lowRiskScans,
    required int messageScans,
    required int linkScans,
    required int totalCommunityReports,
    required int totalBenchmarkRuns,
    _i1yewmlc.BenchmarkRun? latestBenchmarkRun,
    required List<_iu38h6fa.RecentScanSummary> recentScans,
    required List<_iuyj8wpo.CommunityReport> recentReports,
  }) : super._(
         totalScans: totalScans,
         highRiskScans: highRiskScans,
         mediumRiskScans: mediumRiskScans,
         lowRiskScans: lowRiskScans,
         messageScans: messageScans,
         linkScans: linkScans,
         totalCommunityReports: totalCommunityReports,
         totalBenchmarkRuns: totalBenchmarkRuns,
         latestBenchmarkRun: latestBenchmarkRun,
         recentScans: recentScans,
         recentReports: recentReports,
       );

  /// Returns a shallow copy of this [DashboardSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DashboardSummary copyWith({
    int? totalScans,
    int? highRiskScans,
    int? mediumRiskScans,
    int? lowRiskScans,
    int? messageScans,
    int? linkScans,
    int? totalCommunityReports,
    int? totalBenchmarkRuns,
    _i1yewmlc.BenchmarkRun? latestBenchmarkRun =
        const _UndefinedDashboardSummary$latestBenchmarkRun(),
    List<_iu38h6fa.RecentScanSummary>? recentScans,
    List<_iuyj8wpo.CommunityReport>? recentReports,
  }) {
    return DashboardSummary(
      totalScans: totalScans ?? this.totalScans,
      highRiskScans: highRiskScans ?? this.highRiskScans,
      mediumRiskScans: mediumRiskScans ?? this.mediumRiskScans,
      lowRiskScans: lowRiskScans ?? this.lowRiskScans,
      messageScans: messageScans ?? this.messageScans,
      linkScans: linkScans ?? this.linkScans,
      totalCommunityReports:
          totalCommunityReports ?? this.totalCommunityReports,
      totalBenchmarkRuns: totalBenchmarkRuns ?? this.totalBenchmarkRuns,
      latestBenchmarkRun: latestBenchmarkRun is _isc.UndefinedSentinel
          ? this.latestBenchmarkRun?.copyWith()
          : latestBenchmarkRun,
      recentScans:
          recentScans ?? this.recentScans.map((e0) => e0.copyWith()).toList(),
      recentReports:
          recentReports ??
          this.recentReports.map((e0) => e0.copyWith()).toList(),
    );
  }
}
