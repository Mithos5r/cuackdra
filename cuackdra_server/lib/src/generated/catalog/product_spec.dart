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

abstract class ProductSpec
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ProductSpec._({
    this.id,
    required this.label,
    required this.value,
    required this.productId,
    this.product,
  });

  factory ProductSpec({
    int? id,
    required String label,
    required String value,
    required int productId,
    _ils3gdca.Product? product,
  }) = _ProductSpecImpl;

  factory ProductSpec.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProductSpec(
      id: jsonSerialization['id'] as int?,
      label: jsonSerialization['label'] as String,
      value: jsonSerialization['value'] as String,
      productId: jsonSerialization['productId'] as int,
      product: jsonSerialization['product'] == null
          ? null
          : _ij3vv9tz.Protocol().deserialize<_ils3gdca.Product>(
              jsonSerialization['product'],
            ),
    );
  }

  static final t = ProductSpecTable();

  static const db = ProductSpecRepository._();

  @override
  int? id;

  String label;

  String value;

  int productId;

  _ils3gdca.Product? product;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ProductSpec]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ProductSpec copyWith({
    int? id,
    String? label,
    String? value,
    int? productId,
    _ils3gdca.Product? product,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProductSpec',
      if (id != null) 'id': id,
      'label': label,
      'value': value,
      'productId': productId,
      if (product != null) 'product': product?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProductSpec',
      if (id != null) 'id': id,
      'label': label,
      'value': value,
      'productId': productId,
      if (product != null) 'product': product?.toJsonForProtocol(),
    };
  }

  static ProductSpecInclude include({_ils3gdca.ProductInclude? product}) {
    return ProductSpecInclude._(product: product);
  }

  static ProductSpecIncludeList includeList({
    _is.WhereExpressionBuilder<ProductSpecTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProductSpecTable>? orderBy,
    _is.OrderByListBuilder<ProductSpecTable>? orderByList,
    ProductSpecInclude? include,
  }) {
    return ProductSpecIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ProductSpec.t),
      orderByList: orderByList?.call(ProductSpec.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ProductSpecImpl extends ProductSpec {
  _ProductSpecImpl({
    int? id,
    required String label,
    required String value,
    required int productId,
    _ils3gdca.Product? product,
  }) : super._(
         id: id,
         label: label,
         value: value,
         productId: productId,
         product: product,
       );

  /// Returns a shallow copy of this [ProductSpec]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ProductSpec copyWith({
    Object? id = _Undefined,
    String? label,
    String? value,
    int? productId,
    Object? product = _Undefined,
  }) {
    return ProductSpec(
      id: id is int? ? id : this.id,
      label: label ?? this.label,
      value: value ?? this.value,
      productId: productId ?? this.productId,
      product: product is _ils3gdca.Product?
          ? product
          : this.product?.copyWith(),
    );
  }
}

class ProductSpecUpdateTable extends _is.UpdateTable<ProductSpecTable> {
  ProductSpecUpdateTable(super.table);

  _is.ColumnValue<String, String> label(String value) => _is.ColumnValue(
    table.label,
    value,
  );

  _is.ColumnValue<String, String> value(String value) => _is.ColumnValue(
    table.value,
    value,
  );

  _is.ColumnValue<int, int> productId(int value) => _is.ColumnValue(
    table.productId,
    value,
  );
}

class ProductSpecTable extends _is.Table<int?> {
  ProductSpecTable({super.tableRelation}) : super(tableName: 'product_spec') {
    updateTable = ProductSpecUpdateTable(this);
    label = _is.ColumnString(
      'label',
      this,
    );
    value = _is.ColumnString(
      'value',
      this,
    );
    productId = _is.ColumnInt(
      'productId',
      this,
    );
  }

  late final ProductSpecUpdateTable updateTable;

  late final _is.ColumnString label;

  late final _is.ColumnString value;

  late final _is.ColumnInt productId;

  _ils3gdca.ProductTable? _product;

  _ils3gdca.ProductTable get product {
    if (_product != null) return _product!;
    _product = _is.createRelationTable(
      relationFieldName: 'product',
      field: ProductSpec.t.productId,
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
    value,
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

class ProductSpecInclude extends _is.IncludeObject {
  ProductSpecInclude._({_ils3gdca.ProductInclude? product}) {
    _product = product;
  }

  _ils3gdca.ProductInclude? _product;

  @override
  Map<String, _is.Include?> get includes => {'product': _product};

  @override
  _is.Table<int?> get table => ProductSpec.t;
}

class ProductSpecIncludeList extends _is.IncludeList {
  ProductSpecIncludeList._({
    _is.WhereExpressionBuilder<ProductSpecTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ProductSpec.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ProductSpec.t;
}

class ProductSpecRepository {
  const ProductSpecRepository._();

  final attachRow = const ProductSpecAttachRowRepository._();

  /// Returns a list of [ProductSpec]s matching the given query parameters.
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
  Future<List<ProductSpec>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProductSpecTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProductSpecTable>? orderBy,
    _is.OrderByListBuilder<ProductSpecTable>? orderByList,
    _is.Transaction? transaction,
    ProductSpecInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ProductSpec>(
      where: where?.call(ProductSpec.t),
      orderBy: orderBy?.call(ProductSpec.t),
      orderByList: orderByList?.call(ProductSpec.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [ProductSpec] matching the given query parameters.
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
  Future<ProductSpec?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProductSpecTable>? where,
    int? offset,
    _is.OrderByBuilder<ProductSpecTable>? orderBy,
    _is.OrderByListBuilder<ProductSpecTable>? orderByList,
    _is.Transaction? transaction,
    ProductSpecInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ProductSpec>(
      where: where?.call(ProductSpec.t),
      orderBy: orderBy?.call(ProductSpec.t),
      orderByList: orderByList?.call(ProductSpec.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ProductSpec] by its [id] or null if no such row exists.
  Future<ProductSpec?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    ProductSpecInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ProductSpec>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ProductSpec]s in the list and returns the inserted rows.
  ///
  /// The returned [ProductSpec]s will have their `id` fields set.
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
  Future<List<ProductSpec>> insert(
    _is.DatabaseSession session,
    List<ProductSpec> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ProductSpec>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ProductSpec] and returns the inserted row.
  ///
  /// The returned [ProductSpec] will have its `id` field set.
  Future<ProductSpec> insertRow(
    _is.DatabaseSession session,
    ProductSpec row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ProductSpec>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ProductSpec]s in the list and returns the resulting rows.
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
  /// The returned [ProductSpec]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProductSpec>> upsert(
    _is.DatabaseSession session,
    List<ProductSpec> rows, {
    required _is.ColumnSelections<ProductSpecTable> conflictColumns,
    _is.ColumnSelections<ProductSpecTable>? updateColumns,
    _is.WhereExpressionBuilder<ProductSpecTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ProductSpec>(
      rows,
      conflictColumns: conflictColumns(ProductSpec.t),
      updateColumns: updateColumns?.call(ProductSpec.t),
      updateWhere: updateWhere?.call(ProductSpec.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ProductSpec] and returns the resulting row.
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
  /// The returned [ProductSpec] will have its `id` field set.
  Future<ProductSpec?> upsertRow(
    _is.DatabaseSession session,
    ProductSpec row, {
    required _is.ColumnSelections<ProductSpecTable> conflictColumns,
    _is.ColumnSelections<ProductSpecTable>? updateColumns,
    _is.WhereExpressionBuilder<ProductSpecTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ProductSpec>(
      row,
      conflictColumns: conflictColumns(ProductSpec.t),
      updateColumns: updateColumns?.call(ProductSpec.t),
      updateWhere: updateWhere?.call(ProductSpec.t),
      transaction: transaction,
    );
  }

  /// Updates all [ProductSpec]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProductSpec>> update(
    _is.DatabaseSession session,
    List<ProductSpec> rows, {
    _is.ColumnSelections<ProductSpecTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ProductSpec>(
      rows,
      columns: columns?.call(ProductSpec.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ProductSpec]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ProductSpec> updateRow(
    _is.DatabaseSession session,
    ProductSpec row, {
    _is.ColumnSelections<ProductSpecTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ProductSpec>(
      row,
      columns: columns?.call(ProductSpec.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ProductSpec] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ProductSpec?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ProductSpecUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ProductSpec>(
      id,
      columnValues: columnValues(ProductSpec.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ProductSpec]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProductSpec>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ProductSpecUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ProductSpecTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProductSpecTable>? orderBy,
    _is.OrderByListBuilder<ProductSpecTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ProductSpec>(
      columnValues: columnValues(ProductSpec.t.updateTable),
      where: where(ProductSpec.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ProductSpec.t),
      orderByList: orderByList?.call(ProductSpec.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ProductSpec]s in the list and returns the deleted rows.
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
  Future<List<ProductSpec>> delete(
    _is.DatabaseSession session,
    List<ProductSpec> rows, {
    _is.OrderByBuilder<ProductSpecTable>? orderBy,
    _is.OrderByListBuilder<ProductSpecTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ProductSpec>(
      rows,
      orderBy: orderBy?.call(ProductSpec.t),
      orderByList: orderByList?.call(ProductSpec.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ProductSpec].
  Future<ProductSpec> deleteRow(
    _is.DatabaseSession session,
    ProductSpec row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ProductSpec>(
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
  Future<List<ProductSpec>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ProductSpecTable> where,
    _is.OrderByBuilder<ProductSpecTable>? orderBy,
    _is.OrderByListBuilder<ProductSpecTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ProductSpec>(
      where: where(ProductSpec.t),
      orderBy: orderBy?.call(ProductSpec.t),
      orderByList: orderByList?.call(ProductSpec.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProductSpecTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ProductSpec>(
      where: where?.call(ProductSpec.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ProductSpec] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ProductSpecTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ProductSpec>(
      where: where(ProductSpec.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class ProductSpecAttachRowRepository {
  const ProductSpecAttachRowRepository._();

  /// Creates a relation between the given [ProductSpec] and [Product]
  /// by setting the [ProductSpec]'s foreign key `productId` to refer to the [Product].
  Future<void> product(
    _is.DatabaseSession session,
    ProductSpec productSpec,
    _ils3gdca.Product product, {
    _is.Transaction? transaction,
  }) async {
    if (productSpec.id == null) {
      throw ArgumentError.notNull('productSpec.id');
    }
    if (product.id == null) {
      throw ArgumentError.notNull('product.id');
    }

    var $productSpec = productSpec.copyWith(productId: product.id);
    await session.db.updateRow<ProductSpec>(
      $productSpec,
      columns: [ProductSpec.t.productId],
      transaction: transaction,
    );
  }
}
