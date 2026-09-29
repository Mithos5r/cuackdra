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
import '../profile/server_user.dart' as _i2j7teto;

abstract class Cart
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Cart._({
    this.id,
    this.serverUserId,
    this.serverUser,
    this.anonymousId,
  });

  factory Cart({
    int? id,
    int? serverUserId,
    _i2j7teto.ServerUser? serverUser,
    String? anonymousId,
  }) = _CartImpl;

  factory Cart.fromJson(Map<String, dynamic> jsonSerialization) {
    return Cart(
      id: jsonSerialization['id'] as int?,
      serverUserId: jsonSerialization['serverUserId'] as int?,
      serverUser: jsonSerialization['serverUser'] == null
          ? null
          : _ia3a3png.Protocol().deserialize<_i2j7teto.ServerUser>(
              jsonSerialization['serverUser'],
            ),
      anonymousId: jsonSerialization['anonymousId'] as String?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int? serverUserId;

  _i2j7teto.ServerUser? serverUser;

  String? anonymousId;

  /// Returns a shallow copy of this [Cart]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Cart copyWith({
    int? id,
    int? serverUserId,
    _i2j7teto.ServerUser? serverUser,
    String? anonymousId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Cart',
      if (id != null) 'id': id,
      if (serverUserId != null) 'serverUserId': serverUserId,
      if (serverUser != null) 'serverUser': serverUser?.toJson(),
      if (anonymousId != null) 'anonymousId': anonymousId,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Cart',
      if (id != null) 'id': id,
      if (serverUserId != null) 'serverUserId': serverUserId,
      if (serverUser != null) 'serverUser': serverUser?.toJsonForProtocol(),
      if (anonymousId != null) 'anonymousId': anonymousId,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CartImpl extends Cart {
  _CartImpl({
    int? id,
    int? serverUserId,
    _i2j7teto.ServerUser? serverUser,
    String? anonymousId,
  }) : super._(
         id: id,
         serverUserId: serverUserId,
         serverUser: serverUser,
         anonymousId: anonymousId,
       );

  /// Returns a shallow copy of this [Cart]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Cart copyWith({
    Object? id = _Undefined,
    Object? serverUserId = _Undefined,
    Object? serverUser = _Undefined,
    Object? anonymousId = _Undefined,
  }) {
    return Cart(
      id: id is int? ? id : this.id,
      serverUserId: serverUserId is int? ? serverUserId : this.serverUserId,
      serverUser: serverUser is _i2j7teto.ServerUser?
          ? serverUser
          : this.serverUser?.copyWith(),
      anonymousId: anonymousId is String? ? anonymousId : this.anonymousId,
    );
  }
}
