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
  });

  factory Order({
    int? id,
    required int serverUserId,
    _i2j7teto.ServerUser? serverUser,
    required _i2b33p21.OrderStatus status,
    required int totalCents,
    DateTime? eta,
    required DateTime createdAt,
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
  }) : super._(
         id: id,
         serverUserId: serverUserId,
         serverUser: serverUser,
         status: status,
         totalCents: totalCents,
         eta: eta,
         createdAt: createdAt,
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
    );
  }
}
