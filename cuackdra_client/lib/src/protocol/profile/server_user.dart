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
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class ServerUser
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ServerUser._({
    this.id,
    required this.authUserId,
    this.authUser,
    required this.level,
    required this.levelLabel,
    required this.ducksInHome,
    required this.cuacksClub,
    required this.ordersMade,
  });

  factory ServerUser({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    required String level,
    required String levelLabel,
    required int ducksInHome,
    required int cuacksClub,
    required int ordersMade,
  }) = _ServerUserImpl;

  factory ServerUser.fromJson(Map<String, dynamic> jsonSerialization) {
    return ServerUser(
      id: jsonSerialization['id'] as int?,
      authUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _ia3a3png.Protocol().deserialize<_iacc.AuthUser>(
              jsonSerialization['authUser'],
            ),
      level: jsonSerialization['level'] as String,
      levelLabel: jsonSerialization['levelLabel'] as String,
      ducksInHome: jsonSerialization['ducksInHome'] as int,
      cuacksClub: jsonSerialization['cuacksClub'] as int,
      ordersMade: jsonSerialization['ordersMade'] as int,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.UuidValue authUserId;

  _iacc.AuthUser? authUser;

  String level;

  String levelLabel;

  int ducksInHome;

  int cuacksClub;

  int ordersMade;

  /// Returns a shallow copy of this [ServerUser]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ServerUser copyWith({
    int? id,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser,
    String? level,
    String? levelLabel,
    int? ducksInHome,
    int? cuacksClub,
    int? ordersMade,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ServerUser',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'level': level,
      'levelLabel': levelLabel,
      'ducksInHome': ducksInHome,
      'cuacksClub': cuacksClub,
      'ordersMade': ordersMade,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ServerUser',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'level': level,
      'levelLabel': levelLabel,
      'ducksInHome': ducksInHome,
      'cuacksClub': cuacksClub,
      'ordersMade': ordersMade,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ServerUserImpl extends ServerUser {
  _ServerUserImpl({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    required String level,
    required String levelLabel,
    required int ducksInHome,
    required int cuacksClub,
    required int ordersMade,
  }) : super._(
         id: id,
         authUserId: authUserId,
         authUser: authUser,
         level: level,
         levelLabel: levelLabel,
         ducksInHome: ducksInHome,
         cuacksClub: cuacksClub,
         ordersMade: ordersMade,
       );

  /// Returns a shallow copy of this [ServerUser]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ServerUser copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? authUserId,
    Object? authUser = _Undefined,
    String? level,
    String? levelLabel,
    int? ducksInHome,
    int? cuacksClub,
    int? ordersMade,
  }) {
    return ServerUser(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _iacc.AuthUser?
          ? authUser
          : this.authUser?.copyWith(),
      level: level ?? this.level,
      levelLabel: levelLabel ?? this.levelLabel,
      ducksInHome: ducksInHome ?? this.ducksInHome,
      cuacksClub: cuacksClub ?? this.cuacksClub,
      ordersMade: ordersMade ?? this.ordersMade,
    );
  }
}
