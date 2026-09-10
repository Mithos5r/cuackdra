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
import '../cart/cart_item_view.dart' as _idetjvuc;

abstract class CartView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CartView._({
    required this.items,
    required this.totalCents,
    required this.itemCount,
  });

  factory CartView({
    required List<_idetjvuc.CartItemView> items,
    required int totalCents,
    required int itemCount,
  }) = _CartViewImpl;

  factory CartView.fromJson(Map<String, dynamic> jsonSerialization) {
    return CartView(
      items: _ia3a3png.Protocol().deserialize<List<_idetjvuc.CartItemView>>(
        jsonSerialization['items'],
      ),
      totalCents: jsonSerialization['totalCents'] as int,
      itemCount: jsonSerialization['itemCount'] as int,
    );
  }

  List<_idetjvuc.CartItemView> items;

  int totalCents;

  int itemCount;

  /// Returns a shallow copy of this [CartView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CartView copyWith({
    List<_idetjvuc.CartItemView>? items,
    int? totalCents,
    int? itemCount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CartView',
      'items': items.toJson(valueToJson: (v) => v.toJson()),
      'totalCents': totalCents,
      'itemCount': itemCount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CartView',
      'items': items.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'totalCents': totalCents,
      'itemCount': itemCount,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CartViewImpl extends CartView {
  _CartViewImpl({
    required List<_idetjvuc.CartItemView> items,
    required int totalCents,
    required int itemCount,
  }) : super._(
         items: items,
         totalCents: totalCents,
         itemCount: itemCount,
       );

  /// Returns a shallow copy of this [CartView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CartView copyWith({
    List<_idetjvuc.CartItemView>? items,
    int? totalCents,
    int? itemCount,
  }) {
    return CartView(
      items: items ?? this.items.map((e0) => e0.copyWith()).toList(),
      totalCents: totalCents ?? this.totalCents,
      itemCount: itemCount ?? this.itemCount,
    );
  }
}
