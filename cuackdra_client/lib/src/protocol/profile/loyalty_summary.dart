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

abstract class LoyaltySummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  LoyaltySummary._({
    required this.cuacksAvailable,
    required this.cuacksTarget,
    required this.rewardName,
  });

  factory LoyaltySummary({
    required int cuacksAvailable,
    required int cuacksTarget,
    required String rewardName,
  }) = _LoyaltySummaryImpl;

  factory LoyaltySummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return LoyaltySummary(
      cuacksAvailable: jsonSerialization['cuacksAvailable'] as int,
      cuacksTarget: jsonSerialization['cuacksTarget'] as int,
      rewardName: jsonSerialization['rewardName'] as String,
    );
  }

  int cuacksAvailable;

  int cuacksTarget;

  String rewardName;

  /// Returns a shallow copy of this [LoyaltySummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  LoyaltySummary copyWith({
    int? cuacksAvailable,
    int? cuacksTarget,
    String? rewardName,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LoyaltySummary',
      'cuacksAvailable': cuacksAvailable,
      'cuacksTarget': cuacksTarget,
      'rewardName': rewardName,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LoyaltySummary',
      'cuacksAvailable': cuacksAvailable,
      'cuacksTarget': cuacksTarget,
      'rewardName': rewardName,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _LoyaltySummaryImpl extends LoyaltySummary {
  _LoyaltySummaryImpl({
    required int cuacksAvailable,
    required int cuacksTarget,
    required String rewardName,
  }) : super._(
         cuacksAvailable: cuacksAvailable,
         cuacksTarget: cuacksTarget,
         rewardName: rewardName,
       );

  /// Returns a shallow copy of this [LoyaltySummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  LoyaltySummary copyWith({
    int? cuacksAvailable,
    int? cuacksTarget,
    String? rewardName,
  }) {
    return LoyaltySummary(
      cuacksAvailable: cuacksAvailable ?? this.cuacksAvailable,
      cuacksTarget: cuacksTarget ?? this.cuacksTarget,
      rewardName: rewardName ?? this.rewardName,
    );
  }
}
