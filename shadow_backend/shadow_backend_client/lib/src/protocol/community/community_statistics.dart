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

abstract class CommunityStatistics
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CommunityStatistics._({
    required this.totalReports,
    required this.highRiskReports,
    required this.mediumRiskReports,
    required this.lowRiskReports,
    required this.topCategory,
    required this.categoryCounts,
  });

  factory CommunityStatistics({
    required int totalReports,
    required int highRiskReports,
    required int mediumRiskReports,
    required int lowRiskReports,
    required String topCategory,
    required Map<String, int> categoryCounts,
  }) = _CommunityStatisticsImpl;

  factory CommunityStatistics.fromJson(Map<String, dynamic> jsonSerialization) {
    return CommunityStatistics(
      totalReports: jsonSerialization['totalReports'] as int,
      highRiskReports: jsonSerialization['highRiskReports'] as int,
      mediumRiskReports: jsonSerialization['mediumRiskReports'] as int,
      lowRiskReports: jsonSerialization['lowRiskReports'] as int,
      topCategory: jsonSerialization['topCategory'] as String,
      categoryCounts: _i0kwx8to.Protocol().deserialize<Map<String, int>>(
        jsonSerialization['categoryCounts'],
      ),
    );
  }

  int totalReports;

  int highRiskReports;

  int mediumRiskReports;

  int lowRiskReports;

  String topCategory;

  Map<String, int> categoryCounts;

  /// Returns a shallow copy of this [CommunityStatistics]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CommunityStatistics copyWith({
    int? totalReports,
    int? highRiskReports,
    int? mediumRiskReports,
    int? lowRiskReports,
    String? topCategory,
    Map<String, int>? categoryCounts,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CommunityStatistics',
      'totalReports': totalReports,
      'highRiskReports': highRiskReports,
      'mediumRiskReports': mediumRiskReports,
      'lowRiskReports': lowRiskReports,
      'topCategory': topCategory,
      'categoryCounts': categoryCounts.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CommunityStatistics',
      'totalReports': totalReports,
      'highRiskReports': highRiskReports,
      'mediumRiskReports': mediumRiskReports,
      'lowRiskReports': lowRiskReports,
      'topCategory': topCategory,
      'categoryCounts': categoryCounts.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CommunityStatisticsImpl extends CommunityStatistics {
  _CommunityStatisticsImpl({
    required int totalReports,
    required int highRiskReports,
    required int mediumRiskReports,
    required int lowRiskReports,
    required String topCategory,
    required Map<String, int> categoryCounts,
  }) : super._(
         totalReports: totalReports,
         highRiskReports: highRiskReports,
         mediumRiskReports: mediumRiskReports,
         lowRiskReports: lowRiskReports,
         topCategory: topCategory,
         categoryCounts: categoryCounts,
       );

  /// Returns a shallow copy of this [CommunityStatistics]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CommunityStatistics copyWith({
    int? totalReports,
    int? highRiskReports,
    int? mediumRiskReports,
    int? lowRiskReports,
    String? topCategory,
    Map<String, int>? categoryCounts,
  }) {
    return CommunityStatistics(
      totalReports: totalReports ?? this.totalReports,
      highRiskReports: highRiskReports ?? this.highRiskReports,
      mediumRiskReports: mediumRiskReports ?? this.mediumRiskReports,
      lowRiskReports: lowRiskReports ?? this.lowRiskReports,
      topCategory: topCategory ?? this.topCategory,
      categoryCounts:
          categoryCounts ??
          this.categoryCounts.map(
            (
              key0,
              value0,
            ) => MapEntry(
              key0,
              value0,
            ),
          ),
    );
  }
}
