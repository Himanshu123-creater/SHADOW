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
import '../testing/benchmark_case_result.dart' as _it6lrsph;
import '../testing/benchmark_run.dart' as _i1yewmlc;

abstract class BenchmarkRunDetails
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  BenchmarkRunDetails._({
    required this.run,
    required this.results,
  });

  factory BenchmarkRunDetails({
    required _i1yewmlc.BenchmarkRun run,
    required List<_it6lrsph.BenchmarkCaseResult> results,
  }) = _BenchmarkRunDetailsImpl;

  factory BenchmarkRunDetails.fromJson(Map<String, dynamic> jsonSerialization) {
    return BenchmarkRunDetails(
      run: _i0kwx8to.Protocol().deserialize<_i1yewmlc.BenchmarkRun>(
        jsonSerialization['run'],
      ),
      results: _i0kwx8to.Protocol()
          .deserialize<List<_it6lrsph.BenchmarkCaseResult>>(
            jsonSerialization['results'],
          ),
    );
  }

  _i1yewmlc.BenchmarkRun run;

  List<_it6lrsph.BenchmarkCaseResult> results;

  /// Returns a shallow copy of this [BenchmarkRunDetails]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  BenchmarkRunDetails copyWith({
    _i1yewmlc.BenchmarkRun? run,
    List<_it6lrsph.BenchmarkCaseResult>? results,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BenchmarkRunDetails',
      'run': run.toJson(),
      'results': results.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'BenchmarkRunDetails',
      'run': run.toJsonForProtocol(),
      'results': results.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _BenchmarkRunDetailsImpl extends BenchmarkRunDetails {
  _BenchmarkRunDetailsImpl({
    required _i1yewmlc.BenchmarkRun run,
    required List<_it6lrsph.BenchmarkCaseResult> results,
  }) : super._(
         run: run,
         results: results,
       );

  /// Returns a shallow copy of this [BenchmarkRunDetails]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  BenchmarkRunDetails copyWith({
    _i1yewmlc.BenchmarkRun? run,
    List<_it6lrsph.BenchmarkCaseResult>? results,
  }) {
    return BenchmarkRunDetails(
      run: run ?? this.run.copyWith(),
      results: results ?? this.results.map((e0) => e0.copyWith()).toList(),
    );
  }
}
