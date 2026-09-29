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

abstract class NewsArticle
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  NewsArticle._({
    this.id,
    required this.title,
    required this.excerpt,
    required this.category,
    required this.imageUrl,
    required this.date,
    bool? published,
    this.position,
  }) : published = published ?? true;

  factory NewsArticle({
    int? id,
    required String title,
    required String excerpt,
    required String category,
    required String imageUrl,
    required DateTime date,
    bool? published,
    int? position,
  }) = _NewsArticleImpl;

  factory NewsArticle.fromJson(Map<String, dynamic> jsonSerialization) {
    return NewsArticle(
      id: jsonSerialization['id'] as int?,
      title: jsonSerialization['title'] as String,
      excerpt: jsonSerialization['excerpt'] as String,
      category: jsonSerialization['category'] as String,
      imageUrl: jsonSerialization['imageUrl'] as String,
      date: _isc.DateTimeJsonExtension.fromJson(jsonSerialization['date']),
      published: jsonSerialization['published'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['published']),
      position: jsonSerialization['position'] as int?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String title;

  String excerpt;

  String category;

  String imageUrl;

  DateTime date;

  bool published;

  int? position;

  /// Returns a shallow copy of this [NewsArticle]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  NewsArticle copyWith({
    int? id,
    String? title,
    String? excerpt,
    String? category,
    String? imageUrl,
    DateTime? date,
    bool? published,
    int? position,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'NewsArticle',
      if (id != null) 'id': id,
      'title': title,
      'excerpt': excerpt,
      'category': category,
      'imageUrl': imageUrl,
      'date': date.toJson(),
      'published': published,
      if (position != null) 'position': position,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'NewsArticle',
      if (id != null) 'id': id,
      'title': title,
      'excerpt': excerpt,
      'category': category,
      'imageUrl': imageUrl,
      'date': date.toJson(),
      'published': published,
      if (position != null) 'position': position,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _NewsArticleImpl extends NewsArticle {
  _NewsArticleImpl({
    int? id,
    required String title,
    required String excerpt,
    required String category,
    required String imageUrl,
    required DateTime date,
    bool? published,
    int? position,
  }) : super._(
         id: id,
         title: title,
         excerpt: excerpt,
         category: category,
         imageUrl: imageUrl,
         date: date,
         published: published,
         position: position,
       );

  /// Returns a shallow copy of this [NewsArticle]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  NewsArticle copyWith({
    Object? id = _Undefined,
    String? title,
    String? excerpt,
    String? category,
    String? imageUrl,
    DateTime? date,
    bool? published,
    Object? position = _Undefined,
  }) {
    return NewsArticle(
      id: id is int? ? id : this.id,
      title: title ?? this.title,
      excerpt: excerpt ?? this.excerpt,
      category: category ?? this.category,
      imageUrl: imageUrl ?? this.imageUrl,
      date: date ?? this.date,
      published: published ?? this.published,
      position: position is int? ? position : this.position,
    );
  }
}
