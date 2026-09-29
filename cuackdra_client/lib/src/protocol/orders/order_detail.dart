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
import '../orders/order_item.dart' as _iuzd2jqp;
import '../orders/order_view.dart' as _ifptwiu7;

abstract class OrderDetail
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  OrderDetail._({
    required this.order,
    required this.items,
    required this.cuacksEarned,
    this.receiverName,
    this.shippingAddress,
    this.shippingPostalCode,
    this.shippingCity,
    this.shippingPhone,
    this.paymentMethod,
    required this.billingSameAsShipping,
    this.billingName,
    this.billingTaxId,
    this.billingPostalCode,
    this.billingAddress,
  });

  factory OrderDetail({
    required _ifptwiu7.OrderView order,
    required List<_iuzd2jqp.OrderItem> items,
    required int cuacksEarned,
    String? receiverName,
    String? shippingAddress,
    String? shippingPostalCode,
    String? shippingCity,
    String? shippingPhone,
    String? paymentMethod,
    required bool billingSameAsShipping,
    String? billingName,
    String? billingTaxId,
    String? billingPostalCode,
    String? billingAddress,
  }) = _OrderDetailImpl;

  factory OrderDetail.fromJson(Map<String, dynamic> jsonSerialization) {
    return OrderDetail(
      order: _ia3a3png.Protocol().deserialize<_ifptwiu7.OrderView>(
        jsonSerialization['order'],
      ),
      items: _ia3a3png.Protocol().deserialize<List<_iuzd2jqp.OrderItem>>(
        jsonSerialization['items'],
      ),
      cuacksEarned: jsonSerialization['cuacksEarned'] as int,
      receiverName: jsonSerialization['receiverName'] as String?,
      shippingAddress: jsonSerialization['shippingAddress'] as String?,
      shippingPostalCode: jsonSerialization['shippingPostalCode'] as String?,
      shippingCity: jsonSerialization['shippingCity'] as String?,
      shippingPhone: jsonSerialization['shippingPhone'] as String?,
      paymentMethod: jsonSerialization['paymentMethod'] as String?,
      billingSameAsShipping: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['billingSameAsShipping'],
      ),
      billingName: jsonSerialization['billingName'] as String?,
      billingTaxId: jsonSerialization['billingTaxId'] as String?,
      billingPostalCode: jsonSerialization['billingPostalCode'] as String?,
      billingAddress: jsonSerialization['billingAddress'] as String?,
    );
  }

  _ifptwiu7.OrderView order;

  List<_iuzd2jqp.OrderItem> items;

  int cuacksEarned;

  String? receiverName;

  String? shippingAddress;

  String? shippingPostalCode;

  String? shippingCity;

  String? shippingPhone;

  String? paymentMethod;

  bool billingSameAsShipping;

  String? billingName;

  String? billingTaxId;

  String? billingPostalCode;

  String? billingAddress;

  /// Returns a shallow copy of this [OrderDetail]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  OrderDetail copyWith({
    _ifptwiu7.OrderView? order,
    List<_iuzd2jqp.OrderItem>? items,
    int? cuacksEarned,
    String? receiverName,
    String? shippingAddress,
    String? shippingPostalCode,
    String? shippingCity,
    String? shippingPhone,
    String? paymentMethod,
    bool? billingSameAsShipping,
    String? billingName,
    String? billingTaxId,
    String? billingPostalCode,
    String? billingAddress,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'OrderDetail',
      'order': order.toJson(),
      'items': items.toJson(valueToJson: (v) => v.toJson()),
      'cuacksEarned': cuacksEarned,
      if (receiverName != null) 'receiverName': receiverName,
      if (shippingAddress != null) 'shippingAddress': shippingAddress,
      if (shippingPostalCode != null) 'shippingPostalCode': shippingPostalCode,
      if (shippingCity != null) 'shippingCity': shippingCity,
      if (shippingPhone != null) 'shippingPhone': shippingPhone,
      if (paymentMethod != null) 'paymentMethod': paymentMethod,
      'billingSameAsShipping': billingSameAsShipping,
      if (billingName != null) 'billingName': billingName,
      if (billingTaxId != null) 'billingTaxId': billingTaxId,
      if (billingPostalCode != null) 'billingPostalCode': billingPostalCode,
      if (billingAddress != null) 'billingAddress': billingAddress,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'OrderDetail',
      'order': order.toJsonForProtocol(),
      'items': items.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'cuacksEarned': cuacksEarned,
      if (receiverName != null) 'receiverName': receiverName,
      if (shippingAddress != null) 'shippingAddress': shippingAddress,
      if (shippingPostalCode != null) 'shippingPostalCode': shippingPostalCode,
      if (shippingCity != null) 'shippingCity': shippingCity,
      if (shippingPhone != null) 'shippingPhone': shippingPhone,
      if (paymentMethod != null) 'paymentMethod': paymentMethod,
      'billingSameAsShipping': billingSameAsShipping,
      if (billingName != null) 'billingName': billingName,
      if (billingTaxId != null) 'billingTaxId': billingTaxId,
      if (billingPostalCode != null) 'billingPostalCode': billingPostalCode,
      if (billingAddress != null) 'billingAddress': billingAddress,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _OrderDetailImpl extends OrderDetail {
  _OrderDetailImpl({
    required _ifptwiu7.OrderView order,
    required List<_iuzd2jqp.OrderItem> items,
    required int cuacksEarned,
    String? receiverName,
    String? shippingAddress,
    String? shippingPostalCode,
    String? shippingCity,
    String? shippingPhone,
    String? paymentMethod,
    required bool billingSameAsShipping,
    String? billingName,
    String? billingTaxId,
    String? billingPostalCode,
    String? billingAddress,
  }) : super._(
         order: order,
         items: items,
         cuacksEarned: cuacksEarned,
         receiverName: receiverName,
         shippingAddress: shippingAddress,
         shippingPostalCode: shippingPostalCode,
         shippingCity: shippingCity,
         shippingPhone: shippingPhone,
         paymentMethod: paymentMethod,
         billingSameAsShipping: billingSameAsShipping,
         billingName: billingName,
         billingTaxId: billingTaxId,
         billingPostalCode: billingPostalCode,
         billingAddress: billingAddress,
       );

  /// Returns a shallow copy of this [OrderDetail]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  OrderDetail copyWith({
    _ifptwiu7.OrderView? order,
    List<_iuzd2jqp.OrderItem>? items,
    int? cuacksEarned,
    Object? receiverName = _Undefined,
    Object? shippingAddress = _Undefined,
    Object? shippingPostalCode = _Undefined,
    Object? shippingCity = _Undefined,
    Object? shippingPhone = _Undefined,
    Object? paymentMethod = _Undefined,
    bool? billingSameAsShipping,
    Object? billingName = _Undefined,
    Object? billingTaxId = _Undefined,
    Object? billingPostalCode = _Undefined,
    Object? billingAddress = _Undefined,
  }) {
    return OrderDetail(
      order: order ?? this.order.copyWith(),
      items: items ?? this.items.map((e0) => e0.copyWith()).toList(),
      cuacksEarned: cuacksEarned ?? this.cuacksEarned,
      receiverName: receiverName is String? ? receiverName : this.receiverName,
      shippingAddress: shippingAddress is String?
          ? shippingAddress
          : this.shippingAddress,
      shippingPostalCode: shippingPostalCode is String?
          ? shippingPostalCode
          : this.shippingPostalCode,
      shippingCity: shippingCity is String? ? shippingCity : this.shippingCity,
      shippingPhone: shippingPhone is String?
          ? shippingPhone
          : this.shippingPhone,
      paymentMethod: paymentMethod is String?
          ? paymentMethod
          : this.paymentMethod,
      billingSameAsShipping:
          billingSameAsShipping ?? this.billingSameAsShipping,
      billingName: billingName is String? ? billingName : this.billingName,
      billingTaxId: billingTaxId is String? ? billingTaxId : this.billingTaxId,
      billingPostalCode: billingPostalCode is String?
          ? billingPostalCode
          : this.billingPostalCode,
      billingAddress: billingAddress is String?
          ? billingAddress
          : this.billingAddress,
    );
  }
}
