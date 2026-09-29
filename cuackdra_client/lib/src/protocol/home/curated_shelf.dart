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

abstract class CuratedShelf
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CuratedShelf._({
    this.id,
    required this.slug,
  });

  factory CuratedShelf({
    int? id,
    required String slug,
  }) = _CuratedShelfImpl;

  factory CuratedShelf.fromJson(Map<String, dynamic> jsonSerialization) {
    return CuratedShelf(
      id: jsonSerialization['id'] as int?,
      slug: jsonSerialization['slug'] as String,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String slug;

  /// Returns a shallow copy of this [CuratedShelf]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CuratedShelf copyWith({
    int? id,
    String? slug,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CuratedShelf',
      if (id != null) 'id': id,
      'slug': slug,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CuratedShelf',
      if (id != null) 'id': id,
      'slug': slug,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CuratedShelfImpl extends CuratedShelf {
  _CuratedShelfImpl({
    int? id,
    required String slug,
  }) : super._(
         id: id,
         slug: slug,
       );

  /// Returns a shallow copy of this [CuratedShelf]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CuratedShelf copyWith({
    Object? id = _Undefined,
    String? slug,
  }) {
    return CuratedShelf(
      id: id is int? ? id : this.id,
      slug: slug ?? this.slug,
    );
  }
}
