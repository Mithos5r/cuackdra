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
import '../catalog/category.dart' as _i5q6mmbi;

abstract class Product
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Product._({
    this.id,
    required this.name,
    required this.descriptionShort,
    required this.descriptionFull,
    required this.series,
    required this.priceCents,
    this.originalPriceCents,
    required this.ratingScore,
    required this.reviewCount,
    required this.cuackPoints,
    required this.imageUrl,
    required this.gallery,
    required this.badges,
    this.modelUrl,
    this.modelBytes,
    this.modelAutoRotate,
    this.tintColorHex,
    this.serialNumber,
    this.totalEdition,
    required this.published,
    this.categoryId,
    this.category,
  });

  factory Product({
    int? id,
    required String name,
    required String descriptionShort,
    required String descriptionFull,
    required String series,
    required int priceCents,
    int? originalPriceCents,
    required double ratingScore,
    required int reviewCount,
    required int cuackPoints,
    required String imageUrl,
    required List<String> gallery,
    required List<String> badges,
    String? modelUrl,
    int? modelBytes,
    bool? modelAutoRotate,
    String? tintColorHex,
    int? serialNumber,
    int? totalEdition,
    required bool published,
    int? categoryId,
    _i5q6mmbi.Category? category,
  }) = _ProductImpl;

  factory Product.fromJson(Map<String, dynamic> jsonSerialization) {
    return Product(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      descriptionShort: jsonSerialization['descriptionShort'] as String,
      descriptionFull: jsonSerialization['descriptionFull'] as String,
      series: jsonSerialization['series'] as String,
      priceCents: jsonSerialization['priceCents'] as int,
      originalPriceCents: jsonSerialization['originalPriceCents'] as int?,
      ratingScore: (jsonSerialization['ratingScore'] as num).toDouble(),
      reviewCount: jsonSerialization['reviewCount'] as int,
      cuackPoints: jsonSerialization['cuackPoints'] as int,
      imageUrl: jsonSerialization['imageUrl'] as String,
      gallery: _ia3a3png.Protocol().deserialize<List<String>>(
        jsonSerialization['gallery'],
      ),
      badges: _ia3a3png.Protocol().deserialize<List<String>>(
        jsonSerialization['badges'],
      ),
      modelUrl: jsonSerialization['modelUrl'] as String?,
      modelBytes: jsonSerialization['modelBytes'] as int?,
      modelAutoRotate: jsonSerialization['modelAutoRotate'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['modelAutoRotate'],
            ),
      tintColorHex: jsonSerialization['tintColorHex'] as String?,
      serialNumber: jsonSerialization['serialNumber'] as int?,
      totalEdition: jsonSerialization['totalEdition'] as int?,
      published: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['published'],
      ),
      categoryId: jsonSerialization['categoryId'] as int?,
      category: jsonSerialization['category'] == null
          ? null
          : _ia3a3png.Protocol().deserialize<_i5q6mmbi.Category>(
              jsonSerialization['category'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String name;

  String descriptionShort;

  String descriptionFull;

  String series;

  int priceCents;

  int? originalPriceCents;

  double ratingScore;

  int reviewCount;

  int cuackPoints;

  String imageUrl;

  List<String> gallery;

  List<String> badges;

  String? modelUrl;

  int? modelBytes;

  bool? modelAutoRotate;

  String? tintColorHex;

  int? serialNumber;

  int? totalEdition;

  bool published;

  int? categoryId;

  _i5q6mmbi.Category? category;

  /// Returns a shallow copy of this [Product]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Product copyWith({
    int? id,
    String? name,
    String? descriptionShort,
    String? descriptionFull,
    String? series,
    int? priceCents,
    int? originalPriceCents,
    double? ratingScore,
    int? reviewCount,
    int? cuackPoints,
    String? imageUrl,
    List<String>? gallery,
    List<String>? badges,
    String? modelUrl,
    int? modelBytes,
    bool? modelAutoRotate,
    String? tintColorHex,
    int? serialNumber,
    int? totalEdition,
    bool? published,
    int? categoryId,
    _i5q6mmbi.Category? category,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Product',
      if (id != null) 'id': id,
      'name': name,
      'descriptionShort': descriptionShort,
      'descriptionFull': descriptionFull,
      'series': series,
      'priceCents': priceCents,
      if (originalPriceCents != null) 'originalPriceCents': originalPriceCents,
      'ratingScore': ratingScore,
      'reviewCount': reviewCount,
      'cuackPoints': cuackPoints,
      'imageUrl': imageUrl,
      'gallery': gallery.toJson(),
      'badges': badges.toJson(),
      if (modelUrl != null) 'modelUrl': modelUrl,
      if (modelBytes != null) 'modelBytes': modelBytes,
      if (modelAutoRotate != null) 'modelAutoRotate': modelAutoRotate,
      if (tintColorHex != null) 'tintColorHex': tintColorHex,
      if (serialNumber != null) 'serialNumber': serialNumber,
      if (totalEdition != null) 'totalEdition': totalEdition,
      'published': published,
      if (categoryId != null) 'categoryId': categoryId,
      if (category != null) 'category': category?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Product',
      if (id != null) 'id': id,
      'name': name,
      'descriptionShort': descriptionShort,
      'descriptionFull': descriptionFull,
      'series': series,
      'priceCents': priceCents,
      if (originalPriceCents != null) 'originalPriceCents': originalPriceCents,
      'ratingScore': ratingScore,
      'reviewCount': reviewCount,
      'cuackPoints': cuackPoints,
      'imageUrl': imageUrl,
      'gallery': gallery.toJson(),
      'badges': badges.toJson(),
      if (modelUrl != null) 'modelUrl': modelUrl,
      if (modelBytes != null) 'modelBytes': modelBytes,
      if (modelAutoRotate != null) 'modelAutoRotate': modelAutoRotate,
      if (tintColorHex != null) 'tintColorHex': tintColorHex,
      if (serialNumber != null) 'serialNumber': serialNumber,
      if (totalEdition != null) 'totalEdition': totalEdition,
      'published': published,
      if (categoryId != null) 'categoryId': categoryId,
      if (category != null) 'category': category?.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ProductImpl extends Product {
  _ProductImpl({
    int? id,
    required String name,
    required String descriptionShort,
    required String descriptionFull,
    required String series,
    required int priceCents,
    int? originalPriceCents,
    required double ratingScore,
    required int reviewCount,
    required int cuackPoints,
    required String imageUrl,
    required List<String> gallery,
    required List<String> badges,
    String? modelUrl,
    int? modelBytes,
    bool? modelAutoRotate,
    String? tintColorHex,
    int? serialNumber,
    int? totalEdition,
    required bool published,
    int? categoryId,
    _i5q6mmbi.Category? category,
  }) : super._(
         id: id,
         name: name,
         descriptionShort: descriptionShort,
         descriptionFull: descriptionFull,
         series: series,
         priceCents: priceCents,
         originalPriceCents: originalPriceCents,
         ratingScore: ratingScore,
         reviewCount: reviewCount,
         cuackPoints: cuackPoints,
         imageUrl: imageUrl,
         gallery: gallery,
         badges: badges,
         modelUrl: modelUrl,
         modelBytes: modelBytes,
         modelAutoRotate: modelAutoRotate,
         tintColorHex: tintColorHex,
         serialNumber: serialNumber,
         totalEdition: totalEdition,
         published: published,
         categoryId: categoryId,
         category: category,
       );

  /// Returns a shallow copy of this [Product]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Product copyWith({
    Object? id = _Undefined,
    String? name,
    String? descriptionShort,
    String? descriptionFull,
    String? series,
    int? priceCents,
    Object? originalPriceCents = _Undefined,
    double? ratingScore,
    int? reviewCount,
    int? cuackPoints,
    String? imageUrl,
    List<String>? gallery,
    List<String>? badges,
    Object? modelUrl = _Undefined,
    Object? modelBytes = _Undefined,
    Object? modelAutoRotate = _Undefined,
    Object? tintColorHex = _Undefined,
    Object? serialNumber = _Undefined,
    Object? totalEdition = _Undefined,
    bool? published,
    Object? categoryId = _Undefined,
    Object? category = _Undefined,
  }) {
    return Product(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      descriptionShort: descriptionShort ?? this.descriptionShort,
      descriptionFull: descriptionFull ?? this.descriptionFull,
      series: series ?? this.series,
      priceCents: priceCents ?? this.priceCents,
      originalPriceCents: originalPriceCents is int?
          ? originalPriceCents
          : this.originalPriceCents,
      ratingScore: ratingScore ?? this.ratingScore,
      reviewCount: reviewCount ?? this.reviewCount,
      cuackPoints: cuackPoints ?? this.cuackPoints,
      imageUrl: imageUrl ?? this.imageUrl,
      gallery: gallery ?? this.gallery.map((e0) => e0).toList(),
      badges: badges ?? this.badges.map((e0) => e0).toList(),
      modelUrl: modelUrl is String? ? modelUrl : this.modelUrl,
      modelBytes: modelBytes is int? ? modelBytes : this.modelBytes,
      modelAutoRotate: modelAutoRotate is bool?
          ? modelAutoRotate
          : this.modelAutoRotate,
      tintColorHex: tintColorHex is String? ? tintColorHex : this.tintColorHex,
      serialNumber: serialNumber is int? ? serialNumber : this.serialNumber,
      totalEdition: totalEdition is int? ? totalEdition : this.totalEdition,
      published: published ?? this.published,
      categoryId: categoryId is int? ? categoryId : this.categoryId,
      category: category is _i5q6mmbi.Category?
          ? category
          : this.category?.copyWith(),
    );
  }
}
