/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_null_comparison

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:cuackdra_server/src/generated/protocol.dart' as _ij3vv9tz;
import 'package:serverpod/serverpod.dart' as _is;
import '../catalog/category.dart' as _i5q6mmbi;

abstract class Product
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
      gallery: _ij3vv9tz.Protocol().deserialize<List<String>>(
        jsonSerialization['gallery'],
      ),
      badges: _ij3vv9tz.Protocol().deserialize<List<String>>(
        jsonSerialization['badges'],
      ),
      modelUrl: jsonSerialization['modelUrl'] as String?,
      modelBytes: jsonSerialization['modelBytes'] as int?,
      modelAutoRotate: jsonSerialization['modelAutoRotate'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['modelAutoRotate'],
            ),
      tintColorHex: jsonSerialization['tintColorHex'] as String?,
      serialNumber: jsonSerialization['serialNumber'] as int?,
      totalEdition: jsonSerialization['totalEdition'] as int?,
      published: _is.BoolJsonExtension.fromJson(jsonSerialization['published']),
      categoryId: jsonSerialization['categoryId'] as int?,
      category: jsonSerialization['category'] == null
          ? null
          : _ij3vv9tz.Protocol().deserialize<_i5q6mmbi.Category>(
              jsonSerialization['category'],
            ),
    );
  }

  static final t = ProductTable();

  static const db = ProductRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Product]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static ProductInclude include({_i5q6mmbi.CategoryInclude? category}) {
    return ProductInclude._(category: category);
  }

  static ProductIncludeList includeList({
    _is.WhereExpressionBuilder<ProductTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProductTable>? orderBy,
    _is.OrderByListBuilder<ProductTable>? orderByList,
    ProductInclude? include,
  }) {
    return ProductIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Product.t),
      orderByList: orderByList?.call(Product.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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

class ProductUpdateTable extends _is.UpdateTable<ProductTable> {
  ProductUpdateTable(super.table);

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> descriptionShort(String value) =>
      _is.ColumnValue(
        table.descriptionShort,
        value,
      );

  _is.ColumnValue<String, String> descriptionFull(String value) =>
      _is.ColumnValue(
        table.descriptionFull,
        value,
      );

  _is.ColumnValue<String, String> series(String value) => _is.ColumnValue(
    table.series,
    value,
  );

  _is.ColumnValue<int, int> priceCents(int value) => _is.ColumnValue(
    table.priceCents,
    value,
  );

  _is.ColumnValue<int, int> originalPriceCents(int? value) => _is.ColumnValue(
    table.originalPriceCents,
    value,
  );

  _is.ColumnValue<double, double> ratingScore(double value) => _is.ColumnValue(
    table.ratingScore,
    value,
  );

  _is.ColumnValue<int, int> reviewCount(int value) => _is.ColumnValue(
    table.reviewCount,
    value,
  );

  _is.ColumnValue<int, int> cuackPoints(int value) => _is.ColumnValue(
    table.cuackPoints,
    value,
  );

  _is.ColumnValue<String, String> imageUrl(String value) => _is.ColumnValue(
    table.imageUrl,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> gallery(List<String> value) =>
      _is.ColumnValue(
        table.gallery,
        value,
      );

  _is.ColumnValue<List<String>, List<String>> badges(List<String> value) =>
      _is.ColumnValue(
        table.badges,
        value,
      );

  _is.ColumnValue<String, String> modelUrl(String? value) => _is.ColumnValue(
    table.modelUrl,
    value,
  );

  _is.ColumnValue<int, int> modelBytes(int? value) => _is.ColumnValue(
    table.modelBytes,
    value,
  );

  _is.ColumnValue<bool, bool> modelAutoRotate(bool? value) => _is.ColumnValue(
    table.modelAutoRotate,
    value,
  );

  _is.ColumnValue<String, String> tintColorHex(String? value) =>
      _is.ColumnValue(
        table.tintColorHex,
        value,
      );

  _is.ColumnValue<int, int> serialNumber(int? value) => _is.ColumnValue(
    table.serialNumber,
    value,
  );

  _is.ColumnValue<int, int> totalEdition(int? value) => _is.ColumnValue(
    table.totalEdition,
    value,
  );

  _is.ColumnValue<bool, bool> published(bool value) => _is.ColumnValue(
    table.published,
    value,
  );

  _is.ColumnValue<int, int> categoryId(int? value) => _is.ColumnValue(
    table.categoryId,
    value,
  );
}

class ProductTable extends _is.Table<int?> {
  ProductTable({super.tableRelation}) : super(tableName: 'product') {
    updateTable = ProductUpdateTable(this);
    name = _is.ColumnString(
      'name',
      this,
    );
    descriptionShort = _is.ColumnString(
      'descriptionShort',
      this,
    );
    descriptionFull = _is.ColumnString(
      'descriptionFull',
      this,
    );
    series = _is.ColumnString(
      'series',
      this,
    );
    priceCents = _is.ColumnInt(
      'priceCents',
      this,
    );
    originalPriceCents = _is.ColumnInt(
      'originalPriceCents',
      this,
    );
    ratingScore = _is.ColumnDouble(
      'ratingScore',
      this,
    );
    reviewCount = _is.ColumnInt(
      'reviewCount',
      this,
    );
    cuackPoints = _is.ColumnInt(
      'cuackPoints',
      this,
    );
    imageUrl = _is.ColumnString(
      'imageUrl',
      this,
    );
    gallery = _is.ColumnSerializable<List<String>>(
      'gallery',
      this,
    );
    badges = _is.ColumnSerializable<List<String>>(
      'badges',
      this,
    );
    modelUrl = _is.ColumnString(
      'modelUrl',
      this,
    );
    modelBytes = _is.ColumnInt(
      'modelBytes',
      this,
    );
    modelAutoRotate = _is.ColumnBool(
      'modelAutoRotate',
      this,
    );
    tintColorHex = _is.ColumnString(
      'tintColorHex',
      this,
    );
    serialNumber = _is.ColumnInt(
      'serialNumber',
      this,
    );
    totalEdition = _is.ColumnInt(
      'totalEdition',
      this,
    );
    published = _is.ColumnBool(
      'published',
      this,
    );
    categoryId = _is.ColumnInt(
      'categoryId',
      this,
    );
  }

  late final ProductUpdateTable updateTable;

  late final _is.ColumnString name;

  late final _is.ColumnString descriptionShort;

  late final _is.ColumnString descriptionFull;

  late final _is.ColumnString series;

  late final _is.ColumnInt priceCents;

  late final _is.ColumnInt originalPriceCents;

  late final _is.ColumnDouble ratingScore;

  late final _is.ColumnInt reviewCount;

  late final _is.ColumnInt cuackPoints;

  late final _is.ColumnString imageUrl;

  late final _is.ColumnSerializable<List<String>> gallery;

  late final _is.ColumnSerializable<List<String>> badges;

  late final _is.ColumnString modelUrl;

  late final _is.ColumnInt modelBytes;

  late final _is.ColumnBool modelAutoRotate;

  late final _is.ColumnString tintColorHex;

  late final _is.ColumnInt serialNumber;

  late final _is.ColumnInt totalEdition;

  late final _is.ColumnBool published;

  late final _is.ColumnInt categoryId;

  _i5q6mmbi.CategoryTable? _category;

  _i5q6mmbi.CategoryTable get category {
    if (_category != null) return _category!;
    _category = _is.createRelationTable(
      relationFieldName: 'category',
      field: Product.t.categoryId,
      foreignField: _i5q6mmbi.Category.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i5q6mmbi.CategoryTable(tableRelation: foreignTableRelation),
    );
    return _category!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    name,
    descriptionShort,
    descriptionFull,
    series,
    priceCents,
    originalPriceCents,
    ratingScore,
    reviewCount,
    cuackPoints,
    imageUrl,
    gallery,
    badges,
    modelUrl,
    modelBytes,
    modelAutoRotate,
    tintColorHex,
    serialNumber,
    totalEdition,
    published,
    categoryId,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'category') {
      return category;
    }
    return null;
  }
}

class ProductInclude extends _is.IncludeObject {
  ProductInclude._({_i5q6mmbi.CategoryInclude? category}) {
    _category = category;
  }

  _i5q6mmbi.CategoryInclude? _category;

  @override
  Map<String, _is.Include?> get includes => {'category': _category};

  @override
  _is.Table<int?> get table => Product.t;
}

class ProductIncludeList extends _is.IncludeList {
  ProductIncludeList._({
    _is.WhereExpressionBuilder<ProductTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Product.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Product.t;
}

class ProductRepository {
  const ProductRepository._();

  final attachRow = const ProductAttachRowRepository._();

  final detachRow = const ProductDetachRowRepository._();

  /// Returns a list of [Product]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<Product>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProductTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProductTable>? orderBy,
    _is.OrderByListBuilder<ProductTable>? orderByList,
    _is.Transaction? transaction,
    ProductInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Product>(
      where: where?.call(Product.t),
      orderBy: orderBy?.call(Product.t),
      orderByList: orderByList?.call(Product.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [Product] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<Product?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProductTable>? where,
    int? offset,
    _is.OrderByBuilder<ProductTable>? orderBy,
    _is.OrderByListBuilder<ProductTable>? orderByList,
    _is.Transaction? transaction,
    ProductInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Product>(
      where: where?.call(Product.t),
      orderBy: orderBy?.call(Product.t),
      orderByList: orderByList?.call(Product.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Product] by its [id] or null if no such row exists.
  Future<Product?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    ProductInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Product>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Product]s in the list and returns the inserted rows.
  ///
  /// The returned [Product]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Product>> insert(
    _is.DatabaseSession session,
    List<Product> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Product>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Product] and returns the inserted row.
  ///
  /// The returned [Product] will have its `id` field set.
  Future<Product> insertRow(
    _is.DatabaseSession session,
    Product row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Product>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Product]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [Product]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Product>> upsert(
    _is.DatabaseSession session,
    List<Product> rows, {
    required _is.ColumnSelections<ProductTable> conflictColumns,
    _is.ColumnSelections<ProductTable>? updateColumns,
    _is.WhereExpressionBuilder<ProductTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Product>(
      rows,
      conflictColumns: conflictColumns(Product.t),
      updateColumns: updateColumns?.call(Product.t),
      updateWhere: updateWhere?.call(Product.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Product] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [Product] will have its `id` field set.
  Future<Product?> upsertRow(
    _is.DatabaseSession session,
    Product row, {
    required _is.ColumnSelections<ProductTable> conflictColumns,
    _is.ColumnSelections<ProductTable>? updateColumns,
    _is.WhereExpressionBuilder<ProductTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Product>(
      row,
      conflictColumns: conflictColumns(Product.t),
      updateColumns: updateColumns?.call(Product.t),
      updateWhere: updateWhere?.call(Product.t),
      transaction: transaction,
    );
  }

  /// Updates all [Product]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Product>> update(
    _is.DatabaseSession session,
    List<Product> rows, {
    _is.ColumnSelections<ProductTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Product>(
      rows,
      columns: columns?.call(Product.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Product]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Product> updateRow(
    _is.DatabaseSession session,
    Product row, {
    _is.ColumnSelections<ProductTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Product>(
      row,
      columns: columns?.call(Product.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Product] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Product?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ProductUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Product>(
      id,
      columnValues: columnValues(Product.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Product]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Product>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ProductUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ProductTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProductTable>? orderBy,
    _is.OrderByListBuilder<ProductTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Product>(
      columnValues: columnValues(Product.t.updateTable),
      where: where(Product.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Product.t),
      orderByList: orderByList?.call(Product.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Product]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Product>> delete(
    _is.DatabaseSession session,
    List<Product> rows, {
    _is.OrderByBuilder<ProductTable>? orderBy,
    _is.OrderByListBuilder<ProductTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Product>(
      rows,
      orderBy: orderBy?.call(Product.t),
      orderByList: orderByList?.call(Product.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Product].
  Future<Product> deleteRow(
    _is.DatabaseSession session,
    Product row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Product>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Product>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ProductTable> where,
    _is.OrderByBuilder<ProductTable>? orderBy,
    _is.OrderByListBuilder<ProductTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Product>(
      where: where(Product.t),
      orderBy: orderBy?.call(Product.t),
      orderByList: orderByList?.call(Product.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProductTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Product>(
      where: where?.call(Product.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Product] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ProductTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Product>(
      where: where(Product.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class ProductAttachRowRepository {
  const ProductAttachRowRepository._();

  /// Creates a relation between the given [Product] and [Category]
  /// by setting the [Product]'s foreign key `categoryId` to refer to the [Category].
  Future<void> category(
    _is.DatabaseSession session,
    Product product,
    _i5q6mmbi.Category category, {
    _is.Transaction? transaction,
  }) async {
    if (product.id == null) {
      throw ArgumentError.notNull('product.id');
    }
    if (category.id == null) {
      throw ArgumentError.notNull('category.id');
    }

    var $product = product.copyWith(categoryId: category.id);
    await session.db.updateRow<Product>(
      $product,
      columns: [Product.t.categoryId],
      transaction: transaction,
    );
  }
}

class ProductDetachRowRepository {
  const ProductDetachRowRepository._();

  /// Detaches the relation between this [Product] and the [Category] set in `category`
  /// by setting the [Product]'s foreign key `categoryId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> category(
    _is.DatabaseSession session,
    Product product, {
    _is.Transaction? transaction,
  }) async {
    if (product.id == null) {
      throw ArgumentError.notNull('product.id');
    }

    var $product = product.copyWith(categoryId: null);
    await session.db.updateRow<Product>(
      $product,
      columns: [Product.t.categoryId],
      transaction: transaction,
    );
  }
}
