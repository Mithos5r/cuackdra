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

abstract class ProfileUser
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ProfileUser._({
    required this.name,
    required this.email,
    required this.level,
    required this.levelLabel,
    required this.ducksInHome,
    required this.cuacksClub,
    this.avatarUrl,
    required this.ordersMade,
  });

  factory ProfileUser({
    required String name,
    required String email,
    required String level,
    required String levelLabel,
    required int ducksInHome,
    required int cuacksClub,
    String? avatarUrl,
    required int ordersMade,
  }) = _ProfileUserImpl;

  factory ProfileUser.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProfileUser(
      name: jsonSerialization['name'] as String,
      email: jsonSerialization['email'] as String,
      level: jsonSerialization['level'] as String,
      levelLabel: jsonSerialization['levelLabel'] as String,
      ducksInHome: jsonSerialization['ducksInHome'] as int,
      cuacksClub: jsonSerialization['cuacksClub'] as int,
      avatarUrl: jsonSerialization['avatarUrl'] as String?,
      ordersMade: jsonSerialization['ordersMade'] as int,
    );
  }

  String name;

  String email;

  String level;

  String levelLabel;

  int ducksInHome;

  int cuacksClub;

  String? avatarUrl;

  int ordersMade;

  /// Returns a shallow copy of this [ProfileUser]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ProfileUser copyWith({
    String? name,
    String? email,
    String? level,
    String? levelLabel,
    int? ducksInHome,
    int? cuacksClub,
    String? avatarUrl,
    int? ordersMade,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProfileUser',
      'name': name,
      'email': email,
      'level': level,
      'levelLabel': levelLabel,
      'ducksInHome': ducksInHome,
      'cuacksClub': cuacksClub,
      if (avatarUrl != null) 'avatarUrl': avatarUrl,
      'ordersMade': ordersMade,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProfileUser',
      'name': name,
      'email': email,
      'level': level,
      'levelLabel': levelLabel,
      'ducksInHome': ducksInHome,
      'cuacksClub': cuacksClub,
      if (avatarUrl != null) 'avatarUrl': avatarUrl,
      'ordersMade': ordersMade,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ProfileUserImpl extends ProfileUser {
  _ProfileUserImpl({
    required String name,
    required String email,
    required String level,
    required String levelLabel,
    required int ducksInHome,
    required int cuacksClub,
    String? avatarUrl,
    required int ordersMade,
  }) : super._(
         name: name,
         email: email,
         level: level,
         levelLabel: levelLabel,
         ducksInHome: ducksInHome,
         cuacksClub: cuacksClub,
         avatarUrl: avatarUrl,
         ordersMade: ordersMade,
       );

  /// Returns a shallow copy of this [ProfileUser]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ProfileUser copyWith({
    String? name,
    String? email,
    String? level,
    String? levelLabel,
    int? ducksInHome,
    int? cuacksClub,
    Object? avatarUrl = _Undefined,
    int? ordersMade,
  }) {
    return ProfileUser(
      name: name ?? this.name,
      email: email ?? this.email,
      level: level ?? this.level,
      levelLabel: levelLabel ?? this.levelLabel,
      ducksInHome: ducksInHome ?? this.ducksInHome,
      cuacksClub: cuacksClub ?? this.cuacksClub,
      avatarUrl: avatarUrl is String? ? avatarUrl : this.avatarUrl,
      ordersMade: ordersMade ?? this.ordersMade,
    );
  }
}
