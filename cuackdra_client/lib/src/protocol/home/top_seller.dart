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

abstract class TopSeller
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TopSeller._({
    required this.product,
    required this.units,
  });

  factory TopSeller({
    required _ils3gdca.Product product,
    required int units,
  }) = _TopSellerImpl;

  factory TopSeller.fromJson(Map<String, dynamic> jsonSerialization) {
    return TopSeller(
      product: _ia3a3png.Protocol().deserialize<_ils3gdca.Product>(
        jsonSerialization['product'],
      ),
      units: jsonSerialization['units'] as int,
    );
  }

  _ils3gdca.Product product;

  int units;

  /// Returns a shallow copy of this [TopSeller]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TopSeller copyWith({
    _ils3gdca.Product? product,
    int? units,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TopSeller',
      'product': product.toJson(),
      'units': units,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TopSeller',
      'product': product.toJsonForProtocol(),
      'units': units,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _TopSellerImpl extends TopSeller {
  _TopSellerImpl({
    required _ils3gdca.Product product,
    required int units,
  }) : super._(
         product: product,
         units: units,
       );

  /// Returns a shallow copy of this [TopSeller]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TopSeller copyWith({
    _ils3gdca.Product? product,
    int? units,
  }) {
    return TopSeller(
      product: product ?? this.product.copyWith(),
      units: units ?? this.units,
    );
  }
}
