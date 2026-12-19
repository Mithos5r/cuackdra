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

abstract class ProductSpecRow
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ProductSpecRow._({
    required this.label,
    required this.value,
  });

  factory ProductSpecRow({
    required String label,
    required String value,
  }) = _ProductSpecRowImpl;

  factory ProductSpecRow.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProductSpecRow(
      label: jsonSerialization['label'] as String,
      value: jsonSerialization['value'] as String,
    );
  }

  String label;

  String value;

  /// Returns a shallow copy of this [ProductSpecRow]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ProductSpecRow copyWith({
    String? label,
    String? value,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProductSpecRow',
      'label': label,
      'value': value,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProductSpecRow',
      'label': label,
      'value': value,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ProductSpecRowImpl extends ProductSpecRow {
  _ProductSpecRowImpl({
    required String label,
    required String value,
  }) : super._(
         label: label,
         value: value,
       );

  /// Returns a shallow copy of this [ProductSpecRow]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ProductSpecRow copyWith({
    String? label,
    String? value,
  }) {
    return ProductSpecRow(
      label: label ?? this.label,
      value: value ?? this.value,
    );
  }
}
