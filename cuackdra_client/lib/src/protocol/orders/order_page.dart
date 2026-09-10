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
import '../orders/order_view.dart' as _ifptwiu7;

abstract class OrderPage
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  OrderPage._({
    required this.items,
    required this.totalCount,
    required this.page,
    required this.pageSize,
    required this.hasMore,
  });

  factory OrderPage({
    required List<_ifptwiu7.OrderView> items,
    required int totalCount,
    required int page,
    required int pageSize,
    required bool hasMore,
  }) = _OrderPageImpl;

  factory OrderPage.fromJson(Map<String, dynamic> jsonSerialization) {
    return OrderPage(
      items: _ia3a3png.Protocol().deserialize<List<_ifptwiu7.OrderView>>(
        jsonSerialization['items'],
      ),
      totalCount: jsonSerialization['totalCount'] as int,
      page: jsonSerialization['page'] as int,
      pageSize: jsonSerialization['pageSize'] as int,
      hasMore: _isc.BoolJsonExtension.fromJson(jsonSerialization['hasMore']),
    );
  }

  List<_ifptwiu7.OrderView> items;

  int totalCount;

  int page;

  int pageSize;

  bool hasMore;

  /// Returns a shallow copy of this [OrderPage]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  OrderPage copyWith({
    List<_ifptwiu7.OrderView>? items,
    int? totalCount,
    int? page,
    int? pageSize,
    bool? hasMore,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'OrderPage',
      'items': items.toJson(valueToJson: (v) => v.toJson()),
      'totalCount': totalCount,
      'page': page,
      'pageSize': pageSize,
      'hasMore': hasMore,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'OrderPage',
      'items': items.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'totalCount': totalCount,
      'page': page,
      'pageSize': pageSize,
      'hasMore': hasMore,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _OrderPageImpl extends OrderPage {
  _OrderPageImpl({
    required List<_ifptwiu7.OrderView> items,
    required int totalCount,
    required int page,
    required int pageSize,
    required bool hasMore,
  }) : super._(
         items: items,
         totalCount: totalCount,
         page: page,
         pageSize: pageSize,
         hasMore: hasMore,
       );

  /// Returns a shallow copy of this [OrderPage]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  OrderPage copyWith({
    List<_ifptwiu7.OrderView>? items,
    int? totalCount,
    int? page,
    int? pageSize,
    bool? hasMore,
  }) {
    return OrderPage(
      items: items ?? this.items.map((e0) => e0.copyWith()).toList(),
      totalCount: totalCount ?? this.totalCount,
      page: page ?? this.page,
      pageSize: pageSize ?? this.pageSize,
      hasMore: hasMore ?? this.hasMore,
    );
  }
}
