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
import '../home/curated_shelf.dart' as _i7yzopvp;

abstract class CuratedShelfItem
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CuratedShelfItem._({
    this.id,
    required this.shelfId,
    this.shelf,
    required this.productId,
    this.product,
    required this.position,
  });

  factory CuratedShelfItem({
    int? id,
    required int shelfId,
    _i7yzopvp.CuratedShelf? shelf,
    required int productId,
    _ils3gdca.Product? product,
    required int position,
  }) = _CuratedShelfItemImpl;

  factory CuratedShelfItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return CuratedShelfItem(
      id: jsonSerialization['id'] as int?,
      shelfId: jsonSerialization['shelfId'] as int,
      shelf: jsonSerialization['shelf'] == null
          ? null
          : _ij3vv9tz.Protocol().deserialize<_i7yzopvp.CuratedShelf>(
              jsonSerialization['shelf'],
            ),
      productId: jsonSerialization['productId'] as int,
      product: jsonSerialization['product'] == null
          ? null
          : _ij3vv9tz.Protocol().deserialize<_ils3gdca.Product>(
              jsonSerialization['product'],
            ),
      position: jsonSerialization['position'] as int,
    );
  }

  static final t = CuratedShelfItemTable();

  static const db = CuratedShelfItemRepository._();

  @override
  int? id;

  int shelfId;

  _i7yzopvp.CuratedShelf? shelf;

  int productId;

  _ils3gdca.Product? product;

  int position;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CuratedShelfItem]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CuratedShelfItem copyWith({
    int? id,
    int? shelfId,
    _i7yzopvp.CuratedShelf? shelf,
    int? productId,
    _ils3gdca.Product? product,
    int? position,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CuratedShelfItem',
      if (id != null) 'id': id,
      'shelfId': shelfId,
      if (shelf != null) 'shelf': shelf?.toJson(),
      'productId': productId,
      if (product != null) 'product': product?.toJson(),
      'position': position,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CuratedShelfItem',
      if (id != null) 'id': id,
      'shelfId': shelfId,
      if (shelf != null) 'shelf': shelf?.toJsonForProtocol(),
      'productId': productId,
      if (product != null) 'product': product?.toJsonForProtocol(),
      'position': position,
    };
  }

  static CuratedShelfItemInclude include({
    _i7yzopvp.CuratedShelfInclude? shelf,
    _ils3gdca.ProductInclude? product,
  }) {
    return CuratedShelfItemInclude._(
      shelf: shelf,
      product: product,
    );
  }

  static CuratedShelfItemIncludeList includeList({
    _is.WhereExpressionBuilder<CuratedShelfItemTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CuratedShelfItemTable>? orderBy,
    _is.OrderByListBuilder<CuratedShelfItemTable>? orderByList,
    CuratedShelfItemInclude? include,
  }) {
    return CuratedShelfItemIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CuratedShelfItem.t),
      orderByList: orderByList?.call(CuratedShelfItem.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CuratedShelfItemImpl extends CuratedShelfItem {
  _CuratedShelfItemImpl({
    int? id,
    required int shelfId,
    _i7yzopvp.CuratedShelf? shelf,
    required int productId,
    _ils3gdca.Product? product,
    required int position,
  }) : super._(
         id: id,
         shelfId: shelfId,
         shelf: shelf,
         productId: productId,
         product: product,
         position: position,
       );

  /// Returns a shallow copy of this [CuratedShelfItem]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CuratedShelfItem copyWith({
    Object? id = _Undefined,
    int? shelfId,
    Object? shelf = _Undefined,
    int? productId,
    Object? product = _Undefined,
    int? position,
  }) {
    return CuratedShelfItem(
      id: id is int? ? id : this.id,
      shelfId: shelfId ?? this.shelfId,
      shelf: shelf is _i7yzopvp.CuratedShelf? ? shelf : this.shelf?.copyWith(),
      productId: productId ?? this.productId,
      product: product is _ils3gdca.Product?
          ? product
          : this.product?.copyWith(),
      position: position ?? this.position,
    );
  }
}

class CuratedShelfItemUpdateTable
    extends _is.UpdateTable<CuratedShelfItemTable> {
  CuratedShelfItemUpdateTable(super.table);

  _is.ColumnValue<int, int> shelfId(int value) => _is.ColumnValue(
    table.shelfId,
    value,
  );

  _is.ColumnValue<int, int> productId(int value) => _is.ColumnValue(
    table.productId,
    value,
  );

  _is.ColumnValue<int, int> position(int value) => _is.ColumnValue(
    table.position,
    value,
  );
}

class CuratedShelfItemTable extends _is.Table<int?> {
  CuratedShelfItemTable({super.tableRelation})
    : super(tableName: 'curated_shelf_item') {
    updateTable = CuratedShelfItemUpdateTable(this);
    shelfId = _is.ColumnInt(
      'shelfId',
      this,
    );
    productId = _is.ColumnInt(
      'productId',
      this,
    );
    position = _is.ColumnInt(
      'position',
      this,
    );
  }

  late final CuratedShelfItemUpdateTable updateTable;

  late final _is.ColumnInt shelfId;

  _i7yzopvp.CuratedShelfTable? _shelf;

  late final _is.ColumnInt productId;

  _ils3gdca.ProductTable? _product;

  late final _is.ColumnInt position;

  _i7yzopvp.CuratedShelfTable get shelf {
    if (_shelf != null) return _shelf!;
    _shelf = _is.createRelationTable(
      relationFieldName: 'shelf',
      field: CuratedShelfItem.t.shelfId,
      foreignField: _i7yzopvp.CuratedShelf.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i7yzopvp.CuratedShelfTable(tableRelation: foreignTableRelation),
    );
    return _shelf!;
  }

  _ils3gdca.ProductTable get product {
    if (_product != null) return _product!;
    _product = _is.createRelationTable(
      relationFieldName: 'product',
      field: CuratedShelfItem.t.productId,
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
    shelfId,
    productId,
    position,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'shelf') {
      return shelf;
    }
    if (relationField == 'product') {
      return product;
    }
    return null;
  }
}

class CuratedShelfItemInclude extends _is.IncludeObject {
  CuratedShelfItemInclude._({
    _i7yzopvp.CuratedShelfInclude? shelf,
    _ils3gdca.ProductInclude? product,
  }) {
    _shelf = shelf;
    _product = product;
  }

  _i7yzopvp.CuratedShelfInclude? _shelf;

  _ils3gdca.ProductInclude? _product;

  @override
  Map<String, _is.Include?> get includes => {
    'shelf': _shelf,
    'product': _product,
  };

  @override
  _is.Table<int?> get table => CuratedShelfItem.t;
}

class CuratedShelfItemIncludeList extends _is.IncludeList {
  CuratedShelfItemIncludeList._({
    _is.WhereExpressionBuilder<CuratedShelfItemTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CuratedShelfItem.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CuratedShelfItem.t;
}

class CuratedShelfItemRepository {
  const CuratedShelfItemRepository._();

  final attachRow = const CuratedShelfItemAttachRowRepository._();

  /// Returns a list of [CuratedShelfItem]s matching the given query parameters.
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
  Future<List<CuratedShelfItem>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CuratedShelfItemTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CuratedShelfItemTable>? orderBy,
    _is.OrderByListBuilder<CuratedShelfItemTable>? orderByList,
    _is.Transaction? transaction,
    CuratedShelfItemInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CuratedShelfItem>(
      where: where?.call(CuratedShelfItem.t),
      orderBy: orderBy?.call(CuratedShelfItem.t),
      orderByList: orderByList?.call(CuratedShelfItem.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [CuratedShelfItem] matching the given query parameters.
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
  Future<CuratedShelfItem?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CuratedShelfItemTable>? where,
    int? offset,
    _is.OrderByBuilder<CuratedShelfItemTable>? orderBy,
    _is.OrderByListBuilder<CuratedShelfItemTable>? orderByList,
    _is.Transaction? transaction,
    CuratedShelfItemInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CuratedShelfItem>(
      where: where?.call(CuratedShelfItem.t),
      orderBy: orderBy?.call(CuratedShelfItem.t),
      orderByList: orderByList?.call(CuratedShelfItem.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CuratedShelfItem] by its [id] or null if no such row exists.
  Future<CuratedShelfItem?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    CuratedShelfItemInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CuratedShelfItem>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CuratedShelfItem]s in the list and returns the inserted rows.
  ///
  /// The returned [CuratedShelfItem]s will have their `id` fields set.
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
  Future<List<CuratedShelfItem>> insert(
    _is.DatabaseSession session,
    List<CuratedShelfItem> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CuratedShelfItem>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CuratedShelfItem] and returns the inserted row.
  ///
  /// The returned [CuratedShelfItem] will have its `id` field set.
  Future<CuratedShelfItem> insertRow(
    _is.DatabaseSession session,
    CuratedShelfItem row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CuratedShelfItem>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CuratedShelfItem]s in the list and returns the resulting rows.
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
  /// The returned [CuratedShelfItem]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CuratedShelfItem>> upsert(
    _is.DatabaseSession session,
    List<CuratedShelfItem> rows, {
    required _is.ColumnSelections<CuratedShelfItemTable> conflictColumns,
    _is.ColumnSelections<CuratedShelfItemTable>? updateColumns,
    _is.WhereExpressionBuilder<CuratedShelfItemTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CuratedShelfItem>(
      rows,
      conflictColumns: conflictColumns(CuratedShelfItem.t),
      updateColumns: updateColumns?.call(CuratedShelfItem.t),
      updateWhere: updateWhere?.call(CuratedShelfItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CuratedShelfItem] and returns the resulting row.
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
  /// The returned [CuratedShelfItem] will have its `id` field set.
  Future<CuratedShelfItem?> upsertRow(
    _is.DatabaseSession session,
    CuratedShelfItem row, {
    required _is.ColumnSelections<CuratedShelfItemTable> conflictColumns,
    _is.ColumnSelections<CuratedShelfItemTable>? updateColumns,
    _is.WhereExpressionBuilder<CuratedShelfItemTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CuratedShelfItem>(
      row,
      conflictColumns: conflictColumns(CuratedShelfItem.t),
      updateColumns: updateColumns?.call(CuratedShelfItem.t),
      updateWhere: updateWhere?.call(CuratedShelfItem.t),
      transaction: transaction,
    );
  }

  /// Updates all [CuratedShelfItem]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CuratedShelfItem>> update(
    _is.DatabaseSession session,
    List<CuratedShelfItem> rows, {
    _is.ColumnSelections<CuratedShelfItemTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CuratedShelfItem>(
      rows,
      columns: columns?.call(CuratedShelfItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CuratedShelfItem]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CuratedShelfItem> updateRow(
    _is.DatabaseSession session,
    CuratedShelfItem row, {
    _is.ColumnSelections<CuratedShelfItemTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CuratedShelfItem>(
      row,
      columns: columns?.call(CuratedShelfItem.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CuratedShelfItem] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CuratedShelfItem?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CuratedShelfItemUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CuratedShelfItem>(
      id,
      columnValues: columnValues(CuratedShelfItem.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CuratedShelfItem]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CuratedShelfItem>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CuratedShelfItemUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<CuratedShelfItemTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CuratedShelfItemTable>? orderBy,
    _is.OrderByListBuilder<CuratedShelfItemTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CuratedShelfItem>(
      columnValues: columnValues(CuratedShelfItem.t.updateTable),
      where: where(CuratedShelfItem.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CuratedShelfItem.t),
      orderByList: orderByList?.call(CuratedShelfItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CuratedShelfItem]s in the list and returns the deleted rows.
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
  Future<List<CuratedShelfItem>> delete(
    _is.DatabaseSession session,
    List<CuratedShelfItem> rows, {
    _is.OrderByBuilder<CuratedShelfItemTable>? orderBy,
    _is.OrderByListBuilder<CuratedShelfItemTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CuratedShelfItem>(
      rows,
      orderBy: orderBy?.call(CuratedShelfItem.t),
      orderByList: orderByList?.call(CuratedShelfItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CuratedShelfItem].
  Future<CuratedShelfItem> deleteRow(
    _is.DatabaseSession session,
    CuratedShelfItem row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CuratedShelfItem>(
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
  Future<List<CuratedShelfItem>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CuratedShelfItemTable> where,
    _is.OrderByBuilder<CuratedShelfItemTable>? orderBy,
    _is.OrderByListBuilder<CuratedShelfItemTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CuratedShelfItem>(
      where: where(CuratedShelfItem.t),
      orderBy: orderBy?.call(CuratedShelfItem.t),
      orderByList: orderByList?.call(CuratedShelfItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CuratedShelfItemTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CuratedShelfItem>(
      where: where?.call(CuratedShelfItem.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CuratedShelfItem] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CuratedShelfItemTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CuratedShelfItem>(
      where: where(CuratedShelfItem.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class CuratedShelfItemAttachRowRepository {
  const CuratedShelfItemAttachRowRepository._();

  /// Creates a relation between the given [CuratedShelfItem] and [CuratedShelf]
  /// by setting the [CuratedShelfItem]'s foreign key `shelfId` to refer to the [CuratedShelf].
  Future<void> shelf(
    _is.DatabaseSession session,
    CuratedShelfItem curatedShelfItem,
    _i7yzopvp.CuratedShelf shelf, {
    _is.Transaction? transaction,
  }) async {
    if (curatedShelfItem.id == null) {
      throw ArgumentError.notNull('curatedShelfItem.id');
    }
    if (shelf.id == null) {
      throw ArgumentError.notNull('shelf.id');
    }

    var $curatedShelfItem = curatedShelfItem.copyWith(shelfId: shelf.id);
    await session.db.updateRow<CuratedShelfItem>(
      $curatedShelfItem,
      columns: [CuratedShelfItem.t.shelfId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [CuratedShelfItem] and [Product]
  /// by setting the [CuratedShelfItem]'s foreign key `productId` to refer to the [Product].
  Future<void> product(
    _is.DatabaseSession session,
    CuratedShelfItem curatedShelfItem,
    _ils3gdca.Product product, {
    _is.Transaction? transaction,
  }) async {
    if (curatedShelfItem.id == null) {
      throw ArgumentError.notNull('curatedShelfItem.id');
    }
    if (product.id == null) {
      throw ArgumentError.notNull('product.id');
    }

    var $curatedShelfItem = curatedShelfItem.copyWith(productId: product.id);
    await session.db.updateRow<CuratedShelfItem>(
      $curatedShelfItem,
      columns: [CuratedShelfItem.t.productId],
      transaction: transaction,
    );
  }
}
