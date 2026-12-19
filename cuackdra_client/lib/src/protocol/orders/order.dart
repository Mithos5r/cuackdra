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
import '../orders/order_status.dart' as _i2b33p21;
import '../profile/server_user.dart' as _i2j7teto;

abstract class Order
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Order._({
    this.id,
    required this.serverUserId,
    this.serverUser,
    required this.status,
    required this.totalCents,
    this.eta,
    required this.createdAt,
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
    this.idempotencyKey,
  });

  factory Order({
    int? id,
    required int serverUserId,
    _i2j7teto.ServerUser? serverUser,
    required _i2b33p21.OrderStatus status,
    required int totalCents,
    DateTime? eta,
    required DateTime createdAt,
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
    String? idempotencyKey,
  }) = _OrderImpl;

  factory Order.fromJson(Map<String, dynamic> jsonSerialization) {
    return Order(
      id: jsonSerialization['id'] as int?,
      serverUserId: jsonSerialization['serverUserId'] as int,
      serverUser: jsonSerialization['serverUser'] == null
          ? null
          : _ia3a3png.Protocol().deserialize<_i2j7teto.ServerUser>(
              jsonSerialization['serverUser'],
            ),
      status: _i2b33p21.OrderStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      totalCents: jsonSerialization['totalCents'] as int,
      eta: jsonSerialization['eta'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['eta']),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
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
      idempotencyKey: jsonSerialization['idempotencyKey'] as String?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int serverUserId;

  _i2j7teto.ServerUser? serverUser;

  _i2b33p21.OrderStatus status;

  int totalCents;

  DateTime? eta;

  DateTime createdAt;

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

  String? idempotencyKey;

  /// Returns a shallow copy of this [Order]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Order copyWith({
    int? id,
    int? serverUserId,
    _i2j7teto.ServerUser? serverUser,
    _i2b33p21.OrderStatus? status,
    int? totalCents,
    DateTime? eta,
    DateTime? createdAt,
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
    String? idempotencyKey,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Order',
      if (id != null) 'id': id,
      'serverUserId': serverUserId,
      if (serverUser != null) 'serverUser': serverUser?.toJson(),
      'status': status.toJson(),
      'totalCents': totalCents,
      if (eta != null) 'eta': eta?.toJson(),
      'createdAt': createdAt.toJson(),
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
      if (idempotencyKey != null) 'idempotencyKey': idempotencyKey,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Order',
      if (id != null) 'id': id,
      'serverUserId': serverUserId,
      if (serverUser != null) 'serverUser': serverUser?.toJsonForProtocol(),
      'status': status.toJson(),
      'totalCents': totalCents,
      if (eta != null) 'eta': eta?.toJson(),
      'createdAt': createdAt.toJson(),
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
      if (idempotencyKey != null) 'idempotencyKey': idempotencyKey,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _OrderImpl extends Order {
  _OrderImpl({
    int? id,
    required int serverUserId,
    _i2j7teto.ServerUser? serverUser,
    required _i2b33p21.OrderStatus status,
    required int totalCents,
    DateTime? eta,
    required DateTime createdAt,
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
    String? idempotencyKey,
  }) : super._(
         id: id,
         serverUserId: serverUserId,
         serverUser: serverUser,
         status: status,
         totalCents: totalCents,
         eta: eta,
         createdAt: createdAt,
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
         idempotencyKey: idempotencyKey,
       );

  /// Returns a shallow copy of this [Order]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Order copyWith({
    Object? id = _Undefined,
    int? serverUserId,
    Object? serverUser = _Undefined,
    _i2b33p21.OrderStatus? status,
    int? totalCents,
    Object? eta = _Undefined,
    DateTime? createdAt,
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
    Object? idempotencyKey = _Undefined,
  }) {
    return Order(
      id: id is int? ? id : this.id,
      serverUserId: serverUserId ?? this.serverUserId,
      serverUser: serverUser is _i2j7teto.ServerUser?
          ? serverUser
          : this.serverUser?.copyWith(),
      status: status ?? this.status,
      totalCents: totalCents ?? this.totalCents,
      eta: eta is DateTime? ? eta : this.eta,
      createdAt: createdAt ?? this.createdAt,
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
      idempotencyKey: idempotencyKey is String?
          ? idempotencyKey
          : this.idempotencyKey,
    );
  }
}
