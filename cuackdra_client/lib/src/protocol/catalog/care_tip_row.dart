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

abstract class CareTipRow
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CareTipRow._({required this.tip});

  factory CareTipRow({required String tip}) = _CareTipRowImpl;

  factory CareTipRow.fromJson(Map<String, dynamic> jsonSerialization) {
    return CareTipRow(tip: jsonSerialization['tip'] as String);
  }

  String tip;

  /// Returns a shallow copy of this [CareTipRow]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CareTipRow copyWith({String? tip});
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CareTipRow',
      'tip': tip,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CareTipRow',
      'tip': tip,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CareTipRowImpl extends CareTipRow {
  _CareTipRowImpl({required String tip}) : super._(tip: tip);

  /// Returns a shallow copy of this [CareTipRow]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CareTipRow copyWith({String? tip}) {
    return CareTipRow(tip: tip ?? this.tip);
  }
}
