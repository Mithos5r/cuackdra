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
import '../catalog/product.dart' as _ils3gdca;

abstract class ProductFeature
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ProductFeature._({
    this.id,
    required this.label,
    required this.icon,
    required this.productId,
    this.product,
  });

  factory ProductFeature({
    int? id,
    required String label,
    required String icon,
    required int productId,
    _ils3gdca.Product? product,
  }) = _ProductFeatureImpl;

  factory ProductFeature.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProductFeature(
      id: jsonSerialization['id'] as int?,
      label: jsonSerialization['label'] as String,
      icon: jsonSerialization['icon'] as String,
      productId: jsonSerialization['productId'] as int,
      product: jsonSerialization['product'] == null
          ? null
          : _ij3vv9tz.Protocol().deserialize<_ils3gdca.Product>(
              jsonSerialization['product'],
            ),
    );
  }

  static final t = ProductFeatureTable();

  static const db = ProductFeatureRepository._();

  @override
  int? id;

  String label;

  String icon;

  int productId;

  _ils3gdca.Product? product;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ProductFeature]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ProductFeature copyWith({
    int? id,
    String? label,
    String? icon,
    int? productId,
    _ils3gdca.Product? product,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProductFeature',
      if (id != null) 'id': id,
      'label': label,
      'icon': icon,
      'productId': productId,
      if (product != null) 'product': product?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProductFeature',
      if (id != null) 'id': id,
      'label': label,
      'icon': icon,
      'productId': productId,
      if (product != null) 'product': product?.toJsonForProtocol(),
    };
  }

  static ProductFeatureInclude include({_ils3gdca.ProductInclude? product}) {
    return ProductFeatureInclude._(product: product);
  }

  static ProductFeatureIncludeList includeList({
    _is.WhereExpressionBuilder<ProductFeatureTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProductFeatureTable>? orderBy,
    _is.OrderByListBuilder<ProductFeatureTable>? orderByList,
    ProductFeatureInclude? include,
  }) {
    return ProductFeatureIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ProductFeature.t),
      orderByList: orderByList?.call(ProductFeature.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ProductFeatureImpl extends ProductFeature {
  _ProductFeatureImpl({
    int? id,
    required String label,
    required String icon,
    required int productId,
    _ils3gdca.Product? product,
  }) : super._(
         id: id,
         label: label,
         icon: icon,
         productId: productId,
         product: product,
       );

  /// Returns a shallow copy of this [ProductFeature]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ProductFeature copyWith({
    Object? id = _Undefined,
    String? label,
    String? icon,
    int? productId,
    Object? product = _Undefined,
  }) {
    return ProductFeature(
      id: id is int? ? id : this.id,
      label: label ?? this.label,
      icon: icon ?? this.icon,
      productId: productId ?? this.productId,
      product: product is _ils3gdca.Product?
          ? product
          : this.product?.copyWith(),
    );
  }
}

class ProductFeatureUpdateTable extends _is.UpdateTable<ProductFeatureTable> {
  ProductFeatureUpdateTable(super.table);

  _is.ColumnValue<String, String> label(String value) => _is.ColumnValue(
    table.label,
    value,
  );

  _is.ColumnValue<String, String> icon(String value) => _is.ColumnValue(
    table.icon,
    value,
  );

  _is.ColumnValue<int, int> productId(int value) => _is.ColumnValue(
    table.productId,
    value,
  );
}

class ProductFeatureTable extends _is.Table<int?> {
  ProductFeatureTable({super.tableRelation})
    : super(tableName: 'product_feature') {
    updateTable = ProductFeatureUpdateTable(this);
    label = _is.ColumnString(
      'label',
      this,
    );
    icon = _is.ColumnString(
      'icon',
      this,
    );
    productId = _is.ColumnInt(
      'productId',
      this,
    );
  }

  late final ProductFeatureUpdateTable updateTable;

  late final _is.ColumnString label;

  late final _is.ColumnString icon;

  late final _is.ColumnInt productId;

  _ils3gdca.ProductTable? _product;

  _ils3gdca.ProductTable get product {
    if (_product != null) return _product!;
    _product = _is.createRelationTable(
      relationFieldName: 'product',
      field: ProductFeature.t.productId,
      foreignField: _ils3gdca.Product.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _ils3gdca.ProductTable(tableRelation: foreignTableRelation),
    );
    return _product!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    label,
    icon,
    productId,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'product') {
      return product;
    }
    return null;
  }
}

class ProductFeatureInclude extends _is.IncludeObject {
  ProductFeatureInclude._({_ils3gdca.ProductInclude? product}) {
    _product = product;
  }

  _ils3gdca.ProductInclude? _product;

  @override
  Map<String, _is.Include?> get includes => {'product': _product};

  @override
  _is.Table<int?> get table => ProductFeature.t;
}

class ProductFeatureIncludeList extends _is.IncludeList {
  ProductFeatureIncludeList._({
    _is.WhereExpressionBuilder<ProductFeatureTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ProductFeature.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ProductFeature.t;
}

class ProductFeatureRepository {
  const ProductFeatureRepository._();

  final attachRow = const ProductFeatureAttachRowRepository._();

  /// Returns a list of [ProductFeature]s matching the given query parameters.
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
  Future<List<ProductFeature>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProductFeatureTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProductFeatureTable>? orderBy,
    _is.OrderByListBuilder<ProductFeatureTable>? orderByList,
    _is.Transaction? transaction,
    ProductFeatureInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ProductFeature>(
      where: where?.call(ProductFeature.t),
      orderBy: orderBy?.call(ProductFeature.t),
      orderByList: orderByList?.call(ProductFeature.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [ProductFeature] matching the given query parameters.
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
  Future<ProductFeature?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProductFeatureTable>? where,
    int? offset,
    _is.OrderByBuilder<ProductFeatureTable>? orderBy,
    _is.OrderByListBuilder<ProductFeatureTable>? orderByList,
    _is.Transaction? transaction,
    ProductFeatureInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ProductFeature>(
      where: where?.call(ProductFeature.t),
      orderBy: orderBy?.call(ProductFeature.t),
      orderByList: orderByList?.call(ProductFeature.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ProductFeature] by its [id] or null if no such row exists.
  Future<ProductFeature?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    ProductFeatureInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ProductFeature>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ProductFeature]s in the list and returns the inserted rows.
  ///
  /// The returned [ProductFeature]s will have their `id` fields set.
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
  Future<List<ProductFeature>> insert(
    _is.DatabaseSession session,
    List<ProductFeature> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ProductFeature>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ProductFeature] and returns the inserted row.
  ///
  /// The returned [ProductFeature] will have its `id` field set.
  Future<ProductFeature> insertRow(
    _is.DatabaseSession session,
    ProductFeature row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ProductFeature>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ProductFeature]s in the list and returns the resulting rows.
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
  /// The returned [ProductFeature]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProductFeature>> upsert(
    _is.DatabaseSession session,
    List<ProductFeature> rows, {
    required _is.ColumnSelections<ProductFeatureTable> conflictColumns,
    _is.ColumnSelections<ProductFeatureTable>? updateColumns,
    _is.WhereExpressionBuilder<ProductFeatureTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ProductFeature>(
      rows,
      conflictColumns: conflictColumns(ProductFeature.t),
      updateColumns: updateColumns?.call(ProductFeature.t),
      updateWhere: updateWhere?.call(ProductFeature.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ProductFeature] and returns the resulting row.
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
  /// The returned [ProductFeature] will have its `id` field set.
  Future<ProductFeature?> upsertRow(
    _is.DatabaseSession session,
    ProductFeature row, {
    required _is.ColumnSelections<ProductFeatureTable> conflictColumns,
    _is.ColumnSelections<ProductFeatureTable>? updateColumns,
    _is.WhereExpressionBuilder<ProductFeatureTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ProductFeature>(
      row,
      conflictColumns: conflictColumns(ProductFeature.t),
      updateColumns: updateColumns?.call(ProductFeature.t),
      updateWhere: updateWhere?.call(ProductFeature.t),
      transaction: transaction,
    );
  }

  /// Updates all [ProductFeature]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProductFeature>> update(
    _is.DatabaseSession session,
    List<ProductFeature> rows, {
    _is.ColumnSelections<ProductFeatureTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ProductFeature>(
      rows,
      columns: columns?.call(ProductFeature.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ProductFeature]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ProductFeature> updateRow(
    _is.DatabaseSession session,
    ProductFeature row, {
    _is.ColumnSelections<ProductFeatureTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ProductFeature>(
      row,
      columns: columns?.call(ProductFeature.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ProductFeature] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ProductFeature?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ProductFeatureUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ProductFeature>(
      id,
      columnValues: columnValues(ProductFeature.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ProductFeature]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProductFeature>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ProductFeatureUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ProductFeatureTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProductFeatureTable>? orderBy,
    _is.OrderByListBuilder<ProductFeatureTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ProductFeature>(
      columnValues: columnValues(ProductFeature.t.updateTable),
      where: where(ProductFeature.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ProductFeature.t),
      orderByList: orderByList?.call(ProductFeature.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ProductFeature]s in the list and returns the deleted rows.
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
  Future<List<ProductFeature>> delete(
    _is.DatabaseSession session,
    List<ProductFeature> rows, {
    _is.OrderByBuilder<ProductFeatureTable>? orderBy,
    _is.OrderByListBuilder<ProductFeatureTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ProductFeature>(
      rows,
      orderBy: orderBy?.call(ProductFeature.t),
      orderByList: orderByList?.call(ProductFeature.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ProductFeature].
  Future<ProductFeature> deleteRow(
    _is.DatabaseSession session,
    ProductFeature row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ProductFeature>(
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
  Future<List<ProductFeature>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ProductFeatureTable> where,
    _is.OrderByBuilder<ProductFeatureTable>? orderBy,
    _is.OrderByListBuilder<ProductFeatureTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ProductFeature>(
      where: where(ProductFeature.t),
      orderBy: orderBy?.call(ProductFeature.t),
      orderByList: orderByList?.call(ProductFeature.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProductFeatureTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ProductFeature>(
      where: where?.call(ProductFeature.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ProductFeature] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ProductFeatureTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ProductFeature>(
      where: where(ProductFeature.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class ProductFeatureAttachRowRepository {
  const ProductFeatureAttachRowRepository._();

  /// Creates a relation between the given [ProductFeature] and [Product]
  /// by setting the [ProductFeature]'s foreign key `productId` to refer to the [Product].
  Future<void> product(
    _is.DatabaseSession session,
    ProductFeature productFeature,
    _ils3gdca.Product product, {
    _is.Transaction? transaction,
  }) async {
    if (productFeature.id == null) {
      throw ArgumentError.notNull('productFeature.id');
    }
    if (product.id == null) {
      throw ArgumentError.notNull('product.id');
    }

    var $productFeature = productFeature.copyWith(productId: product.id);
    await session.db.updateRow<ProductFeature>(
      $productFeature,
      columns: [ProductFeature.t.productId],
      transaction: transaction,
    );
  }
}
