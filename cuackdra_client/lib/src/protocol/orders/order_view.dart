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
import '../orders/order_status.dart' as _i2b33p21;

abstract class OrderView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  OrderView._({
    required this.id,
    required this.status,
    required this.totalCents,
    required this.createdAt,
    this.eta,
    required this.itemCount,
    required this.cuacksEarned,
    required this.label,
    this.receiverName,
    this.shippingCity,
    this.paymentMethod,
  });

  factory OrderView({
    required int id,
    required _i2b33p21.OrderStatus status,
    required int totalCents,
    required DateTime createdAt,
    DateTime? eta,
    required int itemCount,
    required int cuacksEarned,
    required String label,
    String? receiverName,
    String? shippingCity,
    String? paymentMethod,
  }) = _OrderViewImpl;

  factory OrderView.fromJson(Map<String, dynamic> jsonSerialization) {
    return OrderView(
      id: jsonSerialization['id'] as int,
      status: _i2b33p21.OrderStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      totalCents: jsonSerialization['totalCents'] as int,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      eta: jsonSerialization['eta'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['eta']),
      itemCount: jsonSerialization['itemCount'] as int,
      cuacksEarned: jsonSerialization['cuacksEarned'] as int,
      label: jsonSerialization['label'] as String,
      receiverName: jsonSerialization['receiverName'] as String?,
      shippingCity: jsonSerialization['shippingCity'] as String?,
      paymentMethod: jsonSerialization['paymentMethod'] as String?,
    );
  }

  int id;

  _i2b33p21.OrderStatus status;

  int totalCents;

  DateTime createdAt;

  DateTime? eta;

  int itemCount;

  int cuacksEarned;

  String label;

  String? receiverName;

  String? shippingCity;

  String? paymentMethod;

  /// Returns a shallow copy of this [OrderView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  OrderView copyWith({
    int? id,
    _i2b33p21.OrderStatus? status,
    int? totalCents,
    DateTime? createdAt,
    DateTime? eta,
    int? itemCount,
    int? cuacksEarned,
    String? label,
    String? receiverName,
    String? shippingCity,
    String? paymentMethod,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'OrderView',
      'id': id,
      'status': status.toJson(),
      'totalCents': totalCents,
      'createdAt': createdAt.toJson(),
      if (eta != null) 'eta': eta?.toJson(),
      'itemCount': itemCount,
      'cuacksEarned': cuacksEarned,
      'label': label,
      if (receiverName != null) 'receiverName': receiverName,
      if (shippingCity != null) 'shippingCity': shippingCity,
      if (paymentMethod != null) 'paymentMethod': paymentMethod,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'OrderView',
      'id': id,
      'status': status.toJson(),
      'totalCents': totalCents,
      'createdAt': createdAt.toJson(),
      if (eta != null) 'eta': eta?.toJson(),
      'itemCount': itemCount,
      'cuacksEarned': cuacksEarned,
      'label': label,
      if (receiverName != null) 'receiverName': receiverName,
      if (shippingCity != null) 'shippingCity': shippingCity,
      if (paymentMethod != null) 'paymentMethod': paymentMethod,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _OrderViewImpl extends OrderView {
  _OrderViewImpl({
    required int id,
    required _i2b33p21.OrderStatus status,
    required int totalCents,
    required DateTime createdAt,
    DateTime? eta,
    required int itemCount,
    required int cuacksEarned,
    required String label,
    String? receiverName,
    String? shippingCity,
    String? paymentMethod,
  }) : super._(
         id: id,
         status: status,
         totalCents: totalCents,
         createdAt: createdAt,
         eta: eta,
         itemCount: itemCount,
         cuacksEarned: cuacksEarned,
         label: label,
         receiverName: receiverName,
         shippingCity: shippingCity,
         paymentMethod: paymentMethod,
       );

  /// Returns a shallow copy of this [OrderView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  OrderView copyWith({
    int? id,
    _i2b33p21.OrderStatus? status,
    int? totalCents,
    DateTime? createdAt,
    Object? eta = _Undefined,
    int? itemCount,
    int? cuacksEarned,
    String? label,
    Object? receiverName = _Undefined,
    Object? shippingCity = _Undefined,
    Object? paymentMethod = _Undefined,
  }) {
    return OrderView(
      id: id ?? this.id,
      status: status ?? this.status,
      totalCents: totalCents ?? this.totalCents,
      createdAt: createdAt ?? this.createdAt,
      eta: eta is DateTime? ? eta : this.eta,
      itemCount: itemCount ?? this.itemCount,
      cuacksEarned: cuacksEarned ?? this.cuacksEarned,
      label: label ?? this.label,
      receiverName: receiverName is String? ? receiverName : this.receiverName,
      shippingCity: shippingCity is String? ? shippingCity : this.shippingCity,
      paymentMethod: paymentMethod is String?
          ? paymentMethod
          : this.paymentMethod,
    );
  }
}
