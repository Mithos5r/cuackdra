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
import '../home/curated_shelf.dart' as _i7yzopvp;

abstract class CuratedShelfItem
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CuratedShelfItem._({
    this.id,
    required this.shelfId,
    this.shelf,
    required this.productId,
    this.product,
    required this.position,
  });

  factory CuratedShelfItem({
    int? id,
    required int shelfId,
    _i7yzopvp.CuratedShelf? shelf,
    required int productId,
    _ils3gdca.Product? product,
    required int position,
  }) = _CuratedShelfItemImpl;

  factory CuratedShelfItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return CuratedShelfItem(
      id: jsonSerialization['id'] as int?,
      shelfId: jsonSerialization['shelfId'] as int,
      shelf: jsonSerialization['shelf'] == null
          ? null
          : _ia3a3png.Protocol().deserialize<_i7yzopvp.CuratedShelf>(
              jsonSerialization['shelf'],
            ),
      productId: jsonSerialization['productId'] as int,
      product: jsonSerialization['product'] == null
          ? null
          : _ia3a3png.Protocol().deserialize<_ils3gdca.Product>(
              jsonSerialization['product'],
            ),
      position: jsonSerialization['position'] as int,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int shelfId;

  _i7yzopvp.CuratedShelf? shelf;

  int productId;

  _ils3gdca.Product? product;

  int position;

  /// Returns a shallow copy of this [CuratedShelfItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CuratedShelfItem copyWith({
    int? id,
    int? shelfId,
    _i7yzopvp.CuratedShelf? shelf,
    int? productId,
    _ils3gdca.Product? product,
    int? position,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CuratedShelfItem',
      if (id != null) 'id': id,
      'shelfId': shelfId,
      if (shelf != null) 'shelf': shelf?.toJson(),
      'productId': productId,
      if (product != null) 'product': product?.toJson(),
      'position': position,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CuratedShelfItem',
      if (id != null) 'id': id,
      'shelfId': shelfId,
      if (shelf != null) 'shelf': shelf?.toJsonForProtocol(),
      'productId': productId,
      if (product != null) 'product': product?.toJsonForProtocol(),
      'position': position,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CuratedShelfItemImpl extends CuratedShelfItem {
  _CuratedShelfItemImpl({
    int? id,
    required int shelfId,
    _i7yzopvp.CuratedShelf? shelf,
    required int productId,
    _ils3gdca.Product? product,
    required int position,
  }) : super._(
         id: id,
         shelfId: shelfId,
         shelf: shelf,
         productId: productId,
         product: product,
         position: position,
       );

  /// Returns a shallow copy of this [CuratedShelfItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CuratedShelfItem copyWith({
    Object? id = _Undefined,
    int? shelfId,
    Object? shelf = _Undefined,
    int? productId,
    Object? product = _Undefined,
    int? position,
  }) {
    return CuratedShelfItem(
      id: id is int? ? id : this.id,
      shelfId: shelfId ?? this.shelfId,
      shelf: shelf is _i7yzopvp.CuratedShelf? ? shelf : this.shelf?.copyWith(),
      productId: productId ?? this.productId,
      product: product is _ils3gdca.Product?
          ? product
          : this.product?.copyWith(),
      position: position ?? this.position,
    );
  }
}
