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
import 'package:cuackdra_server/src/generated/protocol.dart' as _ij3vv9tz;
import 'package:serverpod/serverpod.dart' as _is;
import '../catalog/product.dart' as _ils3gdca;

abstract class CartItemView
    implements _is.SerializableModel, _is.ProtocolSerialization {
  CartItemView._({
    required this.cartItemId,
    this.product,
    required this.quantity,
    required this.lineTotalCents,
  });

  factory CartItemView({
    required int cartItemId,
    _ils3gdca.Product? product,
    required int quantity,
    required int lineTotalCents,
  }) = _CartItemViewImpl;

  factory CartItemView.fromJson(Map<String, dynamic> jsonSerialization) {
    return CartItemView(
      cartItemId: jsonSerialization['cartItemId'] as int,
      product: jsonSerialization['product'] == null
          ? null
          : _ij3vv9tz.Protocol().deserialize<_ils3gdca.Product>(
              jsonSerialization['product'],
            ),
      quantity: jsonSerialization['quantity'] as int,
      lineTotalCents: jsonSerialization['lineTotalCents'] as int,
    );
  }

  int cartItemId;

  _ils3gdca.Product? product;

  int quantity;

  int lineTotalCents;

  /// Returns a shallow copy of this [CartItemView]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CartItemView copyWith({
    int? cartItemId,
    _ils3gdca.Product? product,
    int? quantity,
    int? lineTotalCents,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CartItemView',
      'cartItemId': cartItemId,
      if (product != null) 'product': product?.toJson(),
      'quantity': quantity,
      'lineTotalCents': lineTotalCents,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CartItemView',
      'cartItemId': cartItemId,
      if (product != null) 'product': product?.toJsonForProtocol(),
      'quantity': quantity,
      'lineTotalCents': lineTotalCents,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CartItemViewImpl extends CartItemView {
  _CartItemViewImpl({
    required int cartItemId,
    _ils3gdca.Product? product,
    required int quantity,
    required int lineTotalCents,
  }) : super._(
         cartItemId: cartItemId,
         product: product,
         quantity: quantity,
         lineTotalCents: lineTotalCents,
       );

  /// Returns a shallow copy of this [CartItemView]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CartItemView copyWith({
    int? cartItemId,
    Object? product = _Undefined,
    int? quantity,
    int? lineTotalCents,
  }) {
    return CartItemView(
      cartItemId: cartItemId ?? this.cartItemId,
      product: product is _ils3gdca.Product?
          ? product
          : this.product?.copyWith(),
      quantity: quantity ?? this.quantity,
      lineTotalCents: lineTotalCents ?? this.lineTotalCents,
    );
  }
}
