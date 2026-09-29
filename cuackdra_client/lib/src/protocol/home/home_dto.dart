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
import '../home/news_article.dart' as _is0ymqpw;

abstract class HomeFeed
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  HomeFeed._({
    required this.novedades,
    required this.masVendidos,
    required this.favoritos,
    required this.cuackticias,
  });

  factory HomeFeed({
    required List<_ils3gdca.Product> novedades,
    required List<_ils3gdca.Product> masVendidos,
    required List<_ils3gdca.Product> favoritos,
    required List<_is0ymqpw.NewsArticle> cuackticias,
  }) = _HomeFeedImpl;

  factory HomeFeed.fromJson(Map<String, dynamic> jsonSerialization) {
    return HomeFeed(
      novedades: _ia3a3png.Protocol().deserialize<List<_ils3gdca.Product>>(
        jsonSerialization['novedades'],
      ),
      masVendidos: _ia3a3png.Protocol().deserialize<List<_ils3gdca.Product>>(
        jsonSerialization['masVendidos'],
      ),
      favoritos: _ia3a3png.Protocol().deserialize<List<_ils3gdca.Product>>(
        jsonSerialization['favoritos'],
      ),
      cuackticias: _ia3a3png.Protocol()
          .deserialize<List<_is0ymqpw.NewsArticle>>(
            jsonSerialization['cuackticias'],
          ),
    );
  }

  List<_ils3gdca.Product> novedades;

  List<_ils3gdca.Product> masVendidos;

  List<_ils3gdca.Product> favoritos;

  List<_is0ymqpw.NewsArticle> cuackticias;

  /// Returns a shallow copy of this [HomeFeed]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  HomeFeed copyWith({
    List<_ils3gdca.Product>? novedades,
    List<_ils3gdca.Product>? masVendidos,
    List<_ils3gdca.Product>? favoritos,
    List<_is0ymqpw.NewsArticle>? cuackticias,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HomeFeed',
      'novedades': novedades.toJson(valueToJson: (v) => v.toJson()),
      'masVendidos': masVendidos.toJson(valueToJson: (v) => v.toJson()),
      'favoritos': favoritos.toJson(valueToJson: (v) => v.toJson()),
      'cuackticias': cuackticias.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HomeFeed',
      'novedades': novedades.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'masVendidos': masVendidos.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'favoritos': favoritos.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'cuackticias': cuackticias.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _HomeFeedImpl extends HomeFeed {
  _HomeFeedImpl({
    required List<_ils3gdca.Product> novedades,
    required List<_ils3gdca.Product> masVendidos,
    required List<_ils3gdca.Product> favoritos,
    required List<_is0ymqpw.NewsArticle> cuackticias,
  }) : super._(
         novedades: novedades,
         masVendidos: masVendidos,
         favoritos: favoritos,
         cuackticias: cuackticias,
       );

  /// Returns a shallow copy of this [HomeFeed]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  HomeFeed copyWith({
    List<_ils3gdca.Product>? novedades,
    List<_ils3gdca.Product>? masVendidos,
    List<_ils3gdca.Product>? favoritos,
    List<_is0ymqpw.NewsArticle>? cuackticias,
  }) {
    return HomeFeed(
      novedades:
          novedades ?? this.novedades.map((e0) => e0.copyWith()).toList(),
      masVendidos:
          masVendidos ?? this.masVendidos.map((e0) => e0.copyWith()).toList(),
      favoritos:
          favoritos ?? this.favoritos.map((e0) => e0.copyWith()).toList(),
      cuackticias:
          cuackticias ?? this.cuackticias.map((e0) => e0.copyWith()).toList(),
    );
  }
}
