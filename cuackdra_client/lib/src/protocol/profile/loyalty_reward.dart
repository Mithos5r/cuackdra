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

abstract class LoyaltyReward
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  LoyaltyReward._({
    this.id,
    required this.name,
    required this.cuacksCost,
    required this.imageUrl,
  });

  factory LoyaltyReward({
    int? id,
    required String name,
    required int cuacksCost,
    required String imageUrl,
  }) = _LoyaltyRewardImpl;

  factory LoyaltyReward.fromJson(Map<String, dynamic> jsonSerialization) {
    return LoyaltyReward(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      cuacksCost: jsonSerialization['cuacksCost'] as int,
      imageUrl: jsonSerialization['imageUrl'] as String,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String name;

  int cuacksCost;

  String imageUrl;

  /// Returns a shallow copy of this [LoyaltyReward]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  LoyaltyReward copyWith({
    int? id,
    String? name,
    int? cuacksCost,
    String? imageUrl,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LoyaltyReward',
      if (id != null) 'id': id,
      'name': name,
      'cuacksCost': cuacksCost,
      'imageUrl': imageUrl,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LoyaltyReward',
      if (id != null) 'id': id,
      'name': name,
      'cuacksCost': cuacksCost,
      'imageUrl': imageUrl,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _LoyaltyRewardImpl extends LoyaltyReward {
  _LoyaltyRewardImpl({
    int? id,
    required String name,
    required int cuacksCost,
    required String imageUrl,
  }) : super._(
         id: id,
         name: name,
         cuacksCost: cuacksCost,
         imageUrl: imageUrl,
       );

  /// Returns a shallow copy of this [LoyaltyReward]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  LoyaltyReward copyWith({
    Object? id = _Undefined,
    String? name,
    int? cuacksCost,
    String? imageUrl,
  }) {
    return LoyaltyReward(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      cuacksCost: cuacksCost ?? this.cuacksCost,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }
}
