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

abstract class ProductPage
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ProductPage._({
    required this.items,
    required this.totalCount,
    required this.page,
    required this.pageSize,
    required this.hasMore,
  });

  factory ProductPage({
    required List<_ils3gdca.Product> items,
    required int totalCount,
    required int page,
    required int pageSize,
    required bool hasMore,
  }) = _ProductPageImpl;

  factory ProductPage.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProductPage(
      items: _ia3a3png.Protocol().deserialize<List<_ils3gdca.Product>>(
        jsonSerialization['items'],
      ),
      totalCount: jsonSerialization['totalCount'] as int,
      page: jsonSerialization['page'] as int,
      pageSize: jsonSerialization['pageSize'] as int,
      hasMore: _isc.BoolJsonExtension.fromJson(jsonSerialization['hasMore']),
    );
  }

  List<_ils3gdca.Product> items;

  int totalCount;

  int page;

  int pageSize;

  bool hasMore;

  /// Returns a shallow copy of this [ProductPage]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ProductPage copyWith({
    List<_ils3gdca.Product>? items,
    int? totalCount,
    int? page,
    int? pageSize,
    bool? hasMore,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProductPage',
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
      '__className__': 'ProductPage',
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

class _ProductPageImpl extends ProductPage {
  _ProductPageImpl({
    required List<_ils3gdca.Product> items,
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

  /// Returns a shallow copy of this [ProductPage]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ProductPage copyWith({
    List<_ils3gdca.Product>? items,
    int? totalCount,
    int? page,
    int? pageSize,
    bool? hasMore,
  }) {
    return ProductPage(
      items: items ?? this.items.map((e0) => e0.copyWith()).toList(),
      totalCount: totalCount ?? this.totalCount,
      page: page ?? this.page,
      pageSize: pageSize ?? this.pageSize,
      hasMore: hasMore ?? this.hasMore,
    );
  }
}
