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
import '../shared/store_update_kind.dart' as _i68f9o1x;

abstract class StoreUpdate
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  StoreUpdate._({
    required this.kind,
    this.productId,
    this.orderId,
    this.favoriteProductId,
    this.favoriteAdded,
  });

  factory StoreUpdate({
    required _i68f9o1x.StoreUpdateKind kind,
    String? productId,
    int? orderId,
    String? favoriteProductId,
    bool? favoriteAdded,
  }) = _StoreUpdateImpl;

  factory StoreUpdate.fromJson(Map<String, dynamic> jsonSerialization) {
    return StoreUpdate(
      kind: _i68f9o1x.StoreUpdateKind.fromJson(
        (jsonSerialization['kind'] as String),
      ),
      productId: jsonSerialization['productId'] as String?,
      orderId: jsonSerialization['orderId'] as int?,
      favoriteProductId: jsonSerialization['favoriteProductId'] as String?,
      favoriteAdded: jsonSerialization['favoriteAdded'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['favoriteAdded']),
    );
  }

  _i68f9o1x.StoreUpdateKind kind;

  String? productId;

  int? orderId;

  String? favoriteProductId;

  bool? favoriteAdded;

  /// Returns a shallow copy of this [StoreUpdate]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  StoreUpdate copyWith({
    _i68f9o1x.StoreUpdateKind? kind,
    String? productId,
    int? orderId,
    String? favoriteProductId,
    bool? favoriteAdded,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StoreUpdate',
      'kind': kind.toJson(),
      if (productId != null) 'productId': productId,
      if (orderId != null) 'orderId': orderId,
      if (favoriteProductId != null) 'favoriteProductId': favoriteProductId,
      if (favoriteAdded != null) 'favoriteAdded': favoriteAdded,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StoreUpdate',
      'kind': kind.toJson(),
      if (productId != null) 'productId': productId,
      if (orderId != null) 'orderId': orderId,
      if (favoriteProductId != null) 'favoriteProductId': favoriteProductId,
      if (favoriteAdded != null) 'favoriteAdded': favoriteAdded,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StoreUpdateImpl extends StoreUpdate {
  _StoreUpdateImpl({
    required _i68f9o1x.StoreUpdateKind kind,
    String? productId,
    int? orderId,
    String? favoriteProductId,
    bool? favoriteAdded,
  }) : super._(
         kind: kind,
         productId: productId,
         orderId: orderId,
         favoriteProductId: favoriteProductId,
         favoriteAdded: favoriteAdded,
       );

  /// Returns a shallow copy of this [StoreUpdate]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  StoreUpdate copyWith({
    _i68f9o1x.StoreUpdateKind? kind,
    Object? productId = _Undefined,
    Object? orderId = _Undefined,
    Object? favoriteProductId = _Undefined,
    Object? favoriteAdded = _Undefined,
  }) {
    return StoreUpdate(
      kind: kind ?? this.kind,
      productId: productId is String? ? productId : this.productId,
      orderId: orderId is int? ? orderId : this.orderId,
      favoriteProductId: favoriteProductId is String?
          ? favoriteProductId
          : this.favoriteProductId,
      favoriteAdded: favoriteAdded is bool?
          ? favoriteAdded
          : this.favoriteAdded,
    );
  }
}
