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
import '../profile/loyalty_summary.dart' as _immurg4q;
import '../profile/profile_user.dart' as _ij5c789j;

abstract class Profile
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Profile._({
    required this.user,
    required this.loyalty,
    required this.activeOrderCount,
    required this.inTransitCount,
    required this.cartItemCount,
    required this.favoriteCount,
  });

  factory Profile({
    required _ij5c789j.ProfileUser user,
    required _immurg4q.LoyaltySummary loyalty,
    required int activeOrderCount,
    required int inTransitCount,
    required int cartItemCount,
    required int favoriteCount,
  }) = _ProfileImpl;

  factory Profile.fromJson(Map<String, dynamic> jsonSerialization) {
    return Profile(
      user: _ia3a3png.Protocol().deserialize<_ij5c789j.ProfileUser>(
        jsonSerialization['user'],
      ),
      loyalty: _ia3a3png.Protocol().deserialize<_immurg4q.LoyaltySummary>(
        jsonSerialization['loyalty'],
      ),
      activeOrderCount: jsonSerialization['activeOrderCount'] as int,
      inTransitCount: jsonSerialization['inTransitCount'] as int,
      cartItemCount: jsonSerialization['cartItemCount'] as int,
      favoriteCount: jsonSerialization['favoriteCount'] as int,
    );
  }

  _ij5c789j.ProfileUser user;

  _immurg4q.LoyaltySummary loyalty;

  int activeOrderCount;

  int inTransitCount;

  int cartItemCount;

  int favoriteCount;

  /// Returns a shallow copy of this [Profile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Profile copyWith({
    _ij5c789j.ProfileUser? user,
    _immurg4q.LoyaltySummary? loyalty,
    int? activeOrderCount,
    int? inTransitCount,
    int? cartItemCount,
    int? favoriteCount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Profile',
      'user': user.toJson(),
      'loyalty': loyalty.toJson(),
      'activeOrderCount': activeOrderCount,
      'inTransitCount': inTransitCount,
      'cartItemCount': cartItemCount,
      'favoriteCount': favoriteCount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Profile',
      'user': user.toJsonForProtocol(),
      'loyalty': loyalty.toJsonForProtocol(),
      'activeOrderCount': activeOrderCount,
      'inTransitCount': inTransitCount,
      'cartItemCount': cartItemCount,
      'favoriteCount': favoriteCount,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ProfileImpl extends Profile {
  _ProfileImpl({
    required _ij5c789j.ProfileUser user,
    required _immurg4q.LoyaltySummary loyalty,
    required int activeOrderCount,
    required int inTransitCount,
    required int cartItemCount,
    required int favoriteCount,
  }) : super._(
         user: user,
         loyalty: loyalty,
         activeOrderCount: activeOrderCount,
         inTransitCount: inTransitCount,
         cartItemCount: cartItemCount,
         favoriteCount: favoriteCount,
       );

  /// Returns a shallow copy of this [Profile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Profile copyWith({
    _ij5c789j.ProfileUser? user,
    _immurg4q.LoyaltySummary? loyalty,
    int? activeOrderCount,
    int? inTransitCount,
    int? cartItemCount,
    int? favoriteCount,
  }) {
    return Profile(
      user: user ?? this.user.copyWith(),
      loyalty: loyalty ?? this.loyalty.copyWith(),
      activeOrderCount: activeOrderCount ?? this.activeOrderCount,
      inTransitCount: inTransitCount ?? this.inTransitCount,
      cartItemCount: cartItemCount ?? this.cartItemCount,
      favoriteCount: favoriteCount ?? this.favoriteCount,
    );
  }
}
