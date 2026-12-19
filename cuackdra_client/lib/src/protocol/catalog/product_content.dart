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
import '../catalog/care_tip_row.dart' as _i7yfbg1m;
import '../catalog/product.dart' as _ils3gdca;
import '../catalog/product_spec_row.dart' as _is9q2igb;

abstract class ProductContent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ProductContent._({
    required this.product,
    required this.specs,
    required this.careTips,
  });

  factory ProductContent({
    required _ils3gdca.Product product,
    required List<_is9q2igb.ProductSpecRow> specs,
    required List<_i7yfbg1m.CareTipRow> careTips,
  }) = _ProductContentImpl;

  factory ProductContent.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProductContent(
      product: _ia3a3png.Protocol().deserialize<_ils3gdca.Product>(
        jsonSerialization['product'],
      ),
      specs: _ia3a3png.Protocol().deserialize<List<_is9q2igb.ProductSpecRow>>(
        jsonSerialization['specs'],
      ),
      careTips: _ia3a3png.Protocol().deserialize<List<_i7yfbg1m.CareTipRow>>(
        jsonSerialization['careTips'],
      ),
    );
  }

  _ils3gdca.Product product;

  List<_is9q2igb.ProductSpecRow> specs;

  List<_i7yfbg1m.CareTipRow> careTips;

  /// Returns a shallow copy of this [ProductContent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ProductContent copyWith({
    _ils3gdca.Product? product,
    List<_is9q2igb.ProductSpecRow>? specs,
    List<_i7yfbg1m.CareTipRow>? careTips,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProductContent',
      'product': product.toJson(),
      'specs': specs.toJson(valueToJson: (v) => v.toJson()),
      'careTips': careTips.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProductContent',
      'product': product.toJsonForProtocol(),
      'specs': specs.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'careTips': careTips.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ProductContentImpl extends ProductContent {
  _ProductContentImpl({
    required _ils3gdca.Product product,
    required List<_is9q2igb.ProductSpecRow> specs,
    required List<_i7yfbg1m.CareTipRow> careTips,
  }) : super._(
         product: product,
         specs: specs,
         careTips: careTips,
       );

  /// Returns a shallow copy of this [ProductContent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ProductContent copyWith({
    _ils3gdca.Product? product,
    List<_is9q2igb.ProductSpecRow>? specs,
    List<_i7yfbg1m.CareTipRow>? careTips,
  }) {
    return ProductContent(
      product: product ?? this.product.copyWith(),
      specs: specs ?? this.specs.map((e0) => e0.copyWith()).toList(),
      careTips: careTips ?? this.careTips.map((e0) => e0.copyWith()).toList(),
    );
  }
}
