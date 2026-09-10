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
import 'package:cuackdra_client/src/protocol/protocol.dart' as _ia3a3png;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../catalog/product.dart' as _ils3gdca;

abstract class CareTip
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CareTip._({
    this.id,
    required this.tip,
    required this.productId,
    this.product,
  });

  factory CareTip({
    int? id,
    required String tip,
    required int productId,
    _ils3gdca.Product? product,
  }) = _CareTipImpl;

  factory CareTip.fromJson(Map<String, dynamic> jsonSerialization) {
    return CareTip(
      id: jsonSerialization['id'] as int?,
      tip: jsonSerialization['tip'] as String,
      productId: jsonSerialization['productId'] as int,
      product: jsonSerialization['product'] == null
          ? null
          : _ia3a3png.Protocol().deserialize<_ils3gdca.Product>(
              jsonSerialization['product'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String tip;

  int productId;

  _ils3gdca.Product? product;

  /// Returns a shallow copy of this [CareTip]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CareTip copyWith({
    int? id,
    String? tip,
    int? productId,
    _ils3gdca.Product? product,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CareTip',
      if (id != null) 'id': id,
      'tip': tip,
      'productId': productId,
      if (product != null) 'product': product?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CareTip',
      if (id != null) 'id': id,
      'tip': tip,
      'productId': productId,
      if (product != null) 'product': product?.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CareTipImpl extends CareTip {
  _CareTipImpl({
    int? id,
    required String tip,
    required int productId,
    _ils3gdca.Product? product,
  }) : super._(
         id: id,
         tip: tip,
         productId: productId,
         product: product,
       );

  /// Returns a shallow copy of this [CareTip]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CareTip copyWith({
    Object? id = _Undefined,
    String? tip,
    int? productId,
    Object? product = _Undefined,
  }) {
    return CareTip(
      id: id is int? ? id : this.id,
      tip: tip ?? this.tip,
      productId: productId ?? this.productId,
      product: product is _ils3gdca.Product?
          ? product
          : this.product?.copyWith(),
    );
  }
}
