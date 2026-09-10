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
import 'package:cuackdra_server/src/generated/protocol.dart' as _ij3vv9tz;
import 'package:serverpod/serverpod.dart' as _is;
import '../catalog/product.dart' as _ils3gdca;
import '../catalog/product_feature.dart' as _iv6wa4j2;
import '../catalog/product_spec.dart' as _ihx7akgz;
import '../catalog/review.dart' as _ip6tyibj;

abstract class ProductDetail
    implements _is.SerializableModel, _is.ProtocolSerialization {
  ProductDetail._({
    required this.product,
    required this.features,
    required this.specs,
    required this.careTips,
    required this.reviews,
  });

  factory ProductDetail({
    required _ils3gdca.Product product,
    required List<_iv6wa4j2.ProductFeature> features,
    required List<_ihx7akgz.ProductSpec> specs,
    required List<String> careTips,
    required List<_ip6tyibj.Review> reviews,
  }) = _ProductDetailImpl;

  factory ProductDetail.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProductDetail(
      product: _ij3vv9tz.Protocol().deserialize<_ils3gdca.Product>(
        jsonSerialization['product'],
      ),
      features: _ij3vv9tz.Protocol()
          .deserialize<List<_iv6wa4j2.ProductFeature>>(
            jsonSerialization['features'],
          ),
      specs: _ij3vv9tz.Protocol().deserialize<List<_ihx7akgz.ProductSpec>>(
        jsonSerialization['specs'],
      ),
      careTips: _ij3vv9tz.Protocol().deserialize<List<String>>(
        jsonSerialization['careTips'],
      ),
      reviews: _ij3vv9tz.Protocol().deserialize<List<_ip6tyibj.Review>>(
        jsonSerialization['reviews'],
      ),
    );
  }

  _ils3gdca.Product product;

  List<_iv6wa4j2.ProductFeature> features;

  List<_ihx7akgz.ProductSpec> specs;

  List<String> careTips;

  List<_ip6tyibj.Review> reviews;

  /// Returns a shallow copy of this [ProductDetail]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ProductDetail copyWith({
    _ils3gdca.Product? product,
    List<_iv6wa4j2.ProductFeature>? features,
    List<_ihx7akgz.ProductSpec>? specs,
    List<String>? careTips,
    List<_ip6tyibj.Review>? reviews,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProductDetail',
      'product': product.toJson(),
      'features': features.toJson(valueToJson: (v) => v.toJson()),
      'specs': specs.toJson(valueToJson: (v) => v.toJson()),
      'careTips': careTips.toJson(),
      'reviews': reviews.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProductDetail',
      'product': product.toJsonForProtocol(),
      'features': features.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'specs': specs.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'careTips': careTips.toJson(),
      'reviews': reviews.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _ProductDetailImpl extends ProductDetail {
  _ProductDetailImpl({
    required _ils3gdca.Product product,
    required List<_iv6wa4j2.ProductFeature> features,
    required List<_ihx7akgz.ProductSpec> specs,
    required List<String> careTips,
    required List<_ip6tyibj.Review> reviews,
  }) : super._(
         product: product,
         features: features,
         specs: specs,
         careTips: careTips,
         reviews: reviews,
       );

  /// Returns a shallow copy of this [ProductDetail]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ProductDetail copyWith({
    _ils3gdca.Product? product,
    List<_iv6wa4j2.ProductFeature>? features,
    List<_ihx7akgz.ProductSpec>? specs,
    List<String>? careTips,
    List<_ip6tyibj.Review>? reviews,
  }) {
    return ProductDetail(
      product: product ?? this.product.copyWith(),
      features: features ?? this.features.map((e0) => e0.copyWith()).toList(),
      specs: specs ?? this.specs.map((e0) => e0.copyWith()).toList(),
      careTips: careTips ?? this.careTips.map((e0) => e0).toList(),
      reviews: reviews ?? this.reviews.map((e0) => e0.copyWith()).toList(),
    );
  }
}
