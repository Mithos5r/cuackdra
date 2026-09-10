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
import '../cart/cart.dart' as _iz01qyia;
import '../catalog/product.dart' as _ils3gdca;

abstract class CartItem
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CartItem._({
    this.id,
    required this.cartId,
    this.cart,
    required this.productId,
    this.product,
    required this.quantity,
  });

  factory CartItem({
    int? id,
    required int cartId,
    _iz01qyia.Cart? cart,
    required int productId,
    _ils3gdca.Product? product,
    required int quantity,
  }) = _CartItemImpl;

  factory CartItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return CartItem(
      id: jsonSerialization['id'] as int?,
      cartId: jsonSerialization['cartId'] as int,
      cart: jsonSerialization['cart'] == null
          ? null
          : _ia3a3png.Protocol().deserialize<_iz01qyia.Cart>(
              jsonSerialization['cart'],
            ),
      productId: jsonSerialization['productId'] as int,
      product: jsonSerialization['product'] == null
          ? null
          : _ia3a3png.Protocol().deserialize<_ils3gdca.Product>(
              jsonSerialization['product'],
            ),
      quantity: jsonSerialization['quantity'] as int,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int cartId;

  _iz01qyia.Cart? cart;

  int productId;

  _ils3gdca.Product? product;

  int quantity;

  /// Returns a shallow copy of this [CartItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CartItem copyWith({
    int? id,
    int? cartId,
    _iz01qyia.Cart? cart,
    int? productId,
    _ils3gdca.Product? product,
    int? quantity,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CartItem',
      if (id != null) 'id': id,
      'cartId': cartId,
      if (cart != null) 'cart': cart?.toJson(),
      'productId': productId,
      if (product != null) 'product': product?.toJson(),
      'quantity': quantity,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CartItem',
      if (id != null) 'id': id,
      'cartId': cartId,
      if (cart != null) 'cart': cart?.toJsonForProtocol(),
      'productId': productId,
      if (product != null) 'product': product?.toJsonForProtocol(),
      'quantity': quantity,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CartItemImpl extends CartItem {
  _CartItemImpl({
    int? id,
    required int cartId,
    _iz01qyia.Cart? cart,
    required int productId,
    _ils3gdca.Product? product,
    required int quantity,
  }) : super._(
         id: id,
         cartId: cartId,
         cart: cart,
         productId: productId,
         product: product,
         quantity: quantity,
       );

  /// Returns a shallow copy of this [CartItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CartItem copyWith({
    Object? id = _Undefined,
    int? cartId,
    Object? cart = _Undefined,
    int? productId,
    Object? product = _Undefined,
    int? quantity,
  }) {
    return CartItem(
      id: id is int? ? id : this.id,
      cartId: cartId ?? this.cartId,
      cart: cart is _iz01qyia.Cart? ? cart : this.cart?.copyWith(),
      productId: productId ?? this.productId,
      product: product is _ils3gdca.Product?
          ? product
          : this.product?.copyWith(),
      quantity: quantity ?? this.quantity,
    );
  }
}
