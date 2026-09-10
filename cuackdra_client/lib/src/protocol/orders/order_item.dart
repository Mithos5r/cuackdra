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
import '../orders/order.dart' as _ij3i88ow;

abstract class OrderItem
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  OrderItem._({
    this.id,
    required this.orderId,
    this.order,
    required this.productId,
    this.product,
    required this.quantity,
    required this.unitPriceCents,
    required this.cuackPointsEarned,
  });

  factory OrderItem({
    int? id,
    required int orderId,
    _ij3i88ow.Order? order,
    required int productId,
    _ils3gdca.Product? product,
    required int quantity,
    required int unitPriceCents,
    required int cuackPointsEarned,
  }) = _OrderItemImpl;

  factory OrderItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return OrderItem(
      id: jsonSerialization['id'] as int?,
      orderId: jsonSerialization['orderId'] as int,
      order: jsonSerialization['order'] == null
          ? null
          : _ia3a3png.Protocol().deserialize<_ij3i88ow.Order>(
              jsonSerialization['order'],
            ),
      productId: jsonSerialization['productId'] as int,
      product: jsonSerialization['product'] == null
          ? null
          : _ia3a3png.Protocol().deserialize<_ils3gdca.Product>(
              jsonSerialization['product'],
            ),
      quantity: jsonSerialization['quantity'] as int,
      unitPriceCents: jsonSerialization['unitPriceCents'] as int,
      cuackPointsEarned: jsonSerialization['cuackPointsEarned'] as int,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int orderId;

  _ij3i88ow.Order? order;

  int productId;

  _ils3gdca.Product? product;

  int quantity;

  int unitPriceCents;

  int cuackPointsEarned;

  /// Returns a shallow copy of this [OrderItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  OrderItem copyWith({
    int? id,
    int? orderId,
    _ij3i88ow.Order? order,
    int? productId,
    _ils3gdca.Product? product,
    int? quantity,
    int? unitPriceCents,
    int? cuackPointsEarned,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'OrderItem',
      if (id != null) 'id': id,
      'orderId': orderId,
      if (order != null) 'order': order?.toJson(),
      'productId': productId,
      if (product != null) 'product': product?.toJson(),
      'quantity': quantity,
      'unitPriceCents': unitPriceCents,
      'cuackPointsEarned': cuackPointsEarned,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'OrderItem',
      if (id != null) 'id': id,
      'orderId': orderId,
      if (order != null) 'order': order?.toJsonForProtocol(),
      'productId': productId,
      if (product != null) 'product': product?.toJsonForProtocol(),
      'quantity': quantity,
      'unitPriceCents': unitPriceCents,
      'cuackPointsEarned': cuackPointsEarned,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _OrderItemImpl extends OrderItem {
  _OrderItemImpl({
    int? id,
    required int orderId,
    _ij3i88ow.Order? order,
    required int productId,
    _ils3gdca.Product? product,
    required int quantity,
    required int unitPriceCents,
    required int cuackPointsEarned,
  }) : super._(
         id: id,
         orderId: orderId,
         order: order,
         productId: productId,
         product: product,
         quantity: quantity,
         unitPriceCents: unitPriceCents,
         cuackPointsEarned: cuackPointsEarned,
       );

  /// Returns a shallow copy of this [OrderItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  OrderItem copyWith({
    Object? id = _Undefined,
    int? orderId,
    Object? order = _Undefined,
    int? productId,
    Object? product = _Undefined,
    int? quantity,
    int? unitPriceCents,
    int? cuackPointsEarned,
  }) {
    return OrderItem(
      id: id is int? ? id : this.id,
      orderId: orderId ?? this.orderId,
      order: order is _ij3i88ow.Order? ? order : this.order?.copyWith(),
      productId: productId ?? this.productId,
      product: product is _ils3gdca.Product?
          ? product
          : this.product?.copyWith(),
      quantity: quantity ?? this.quantity,
      unitPriceCents: unitPriceCents ?? this.unitPriceCents,
      cuackPointsEarned: cuackPointsEarned ?? this.cuackPointsEarned,
    );
  }
}
