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
import '../orders/order_item.dart' as _iuzd2jqp;
import '../orders/order_view.dart' as _ifptwiu7;

abstract class OrderDetail
    implements _is.SerializableModel, _is.ProtocolSerialization {
  OrderDetail._({
    required this.order,
    required this.items,
    required this.cuacksEarned,
  });

  factory OrderDetail({
    required _ifptwiu7.OrderView order,
    required List<_iuzd2jqp.OrderItem> items,
    required int cuacksEarned,
  }) = _OrderDetailImpl;

  factory OrderDetail.fromJson(Map<String, dynamic> jsonSerialization) {
    return OrderDetail(
      order: _ij3vv9tz.Protocol().deserialize<_ifptwiu7.OrderView>(
        jsonSerialization['order'],
      ),
      items: _ij3vv9tz.Protocol().deserialize<List<_iuzd2jqp.OrderItem>>(
        jsonSerialization['items'],
      ),
      cuacksEarned: jsonSerialization['cuacksEarned'] as int,
    );
  }

  _ifptwiu7.OrderView order;

  List<_iuzd2jqp.OrderItem> items;

  int cuacksEarned;

  /// Returns a shallow copy of this [OrderDetail]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  OrderDetail copyWith({
    _ifptwiu7.OrderView? order,
    List<_iuzd2jqp.OrderItem>? items,
    int? cuacksEarned,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'OrderDetail',
      'order': order.toJson(),
      'items': items.toJson(valueToJson: (v) => v.toJson()),
      'cuacksEarned': cuacksEarned,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'OrderDetail',
      'order': order.toJsonForProtocol(),
      'items': items.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'cuacksEarned': cuacksEarned,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _OrderDetailImpl extends OrderDetail {
  _OrderDetailImpl({
    required _ifptwiu7.OrderView order,
    required List<_iuzd2jqp.OrderItem> items,
    required int cuacksEarned,
  }) : super._(
         order: order,
         items: items,
         cuacksEarned: cuacksEarned,
       );

  /// Returns a shallow copy of this [OrderDetail]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  OrderDetail copyWith({
    _ifptwiu7.OrderView? order,
    List<_iuzd2jqp.OrderItem>? items,
    int? cuacksEarned,
  }) {
    return OrderDetail(
      order: order ?? this.order.copyWith(),
      items: items ?? this.items.map((e0) => e0.copyWith()).toList(),
      cuacksEarned: cuacksEarned ?? this.cuacksEarned,
    );
  }
}
