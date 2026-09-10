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
import '../catalog/product.dart' as _ils3gdca;
import '../profile/server_user.dart' as _i2j7teto;

abstract class Favorite
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Favorite._({
    this.id,
    required this.serverUserId,
    this.serverUser,
    required this.productId,
    this.product,
  });

  factory Favorite({
    int? id,
    required int serverUserId,
    _i2j7teto.ServerUser? serverUser,
    required int productId,
    _ils3gdca.Product? product,
  }) = _FavoriteImpl;

  factory Favorite.fromJson(Map<String, dynamic> jsonSerialization) {
    return Favorite(
      id: jsonSerialization['id'] as int?,
      serverUserId: jsonSerialization['serverUserId'] as int,
      serverUser: jsonSerialization['serverUser'] == null
          ? null
          : _ia3a3png.Protocol().deserialize<_i2j7teto.ServerUser>(
              jsonSerialization['serverUser'],
            ),
      productId: jsonSerialization['productId'] as int,
      product: jsonSerialization['product'] == null
          ? null
          : _ia3a3png.Protocol().deserialize<_ils3gdca.Product>(
              jsonSerialization['product'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int serverUserId;

  _i2j7teto.ServerUser? serverUser;

  int productId;

  _ils3gdca.Product? product;

  /// Returns a shallow copy of this [Favorite]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Favorite copyWith({
    int? id,
    int? serverUserId,
    _i2j7teto.ServerUser? serverUser,
    int? productId,
    _ils3gdca.Product? product,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Favorite',
      if (id != null) 'id': id,
      'serverUserId': serverUserId,
      if (serverUser != null) 'serverUser': serverUser?.toJson(),
      'productId': productId,
      if (product != null) 'product': product?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Favorite',
      if (id != null) 'id': id,
      'serverUserId': serverUserId,
      if (serverUser != null) 'serverUser': serverUser?.toJsonForProtocol(),
      'productId': productId,
      if (product != null) 'product': product?.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FavoriteImpl extends Favorite {
  _FavoriteImpl({
    int? id,
    required int serverUserId,
    _i2j7teto.ServerUser? serverUser,
    required int productId,
    _ils3gdca.Product? product,
  }) : super._(
         id: id,
         serverUserId: serverUserId,
         serverUser: serverUser,
         productId: productId,
         product: product,
       );

  /// Returns a shallow copy of this [Favorite]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Favorite copyWith({
    Object? id = _Undefined,
    int? serverUserId,
    Object? serverUser = _Undefined,
    int? productId,
    Object? product = _Undefined,
  }) {
    return Favorite(
      id: id is int? ? id : this.id,
      serverUserId: serverUserId ?? this.serverUserId,
      serverUser: serverUser is _i2j7teto.ServerUser?
          ? serverUser
          : this.serverUser?.copyWith(),
      productId: productId ?? this.productId,
      product: product is _ils3gdca.Product?
          ? product
          : this.product?.copyWith(),
    );
  }
}
