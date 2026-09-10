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

abstract class CareTip
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CareTip._({
    this.id,
    required this.tip,
    required this.productId,
    this.product,
  });

  factory CareTip({
    int? id,
    required String tip,
    required int productId,
    _ils3gdca.Product? product,
  }) = _CareTipImpl;

  factory CareTip.fromJson(Map<String, dynamic> jsonSerialization) {
    return CareTip(
      id: jsonSerialization['id'] as int?,
      tip: jsonSerialization['tip'] as String,
      productId: jsonSerialization['productId'] as int,
      product: jsonSerialization['product'] == null
          ? null
          : _ij3vv9tz.Protocol().deserialize<_ils3gdca.Product>(
              jsonSerialization['product'],
            ),
    );
  }

  static final t = CareTipTable();

  static const db = CareTipRepository._();

  @override
  int? id;

  String tip;

  int productId;

  _ils3gdca.Product? product;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CareTip]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CareTip copyWith({
    int? id,
    String? tip,
    int? productId,
    _ils3gdca.Product? product,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CareTip',
      if (id != null) 'id': id,
      'tip': tip,
      'productId': productId,
      if (product != null) 'product': product?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CareTip',
      if (id != null) 'id': id,
      'tip': tip,
      'productId': productId,
      if (product != null) 'product': product?.toJsonForProtocol(),
    };
  }

  static CareTipInclude include({_ils3gdca.ProductInclude? product}) {
    return CareTipInclude._(product: product);
  }

  static CareTipIncludeList includeList({
    _is.WhereExpressionBuilder<CareTipTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CareTipTable>? orderBy,
    _is.OrderByListBuilder<CareTipTable>? orderByList,
    CareTipInclude? include,
  }) {
    return CareTipIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CareTip.t),
      orderByList: orderByList?.call(CareTip.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CareTipImpl extends CareTip {
  _CareTipImpl({
    int? id,
    required String tip,
    required int productId,
    _ils3gdca.Product? product,
  }) : super._(
         id: id,
         tip: tip,
         productId: productId,
         product: product,
       );

  /// Returns a shallow copy of this [CareTip]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CareTip copyWith({
    Object? id = _Undefined,
    String? tip,
    int? productId,
    Object? product = _Undefined,
  }) {
    return CareTip(
      id: id is int? ? id : this.id,
      tip: tip ?? this.tip,
      productId: productId ?? this.productId,
      product: product is _ils3gdca.Product?
          ? product
          : this.product?.copyWith(),
    );
  }
}

class CareTipUpdateTable extends _is.UpdateTable<CareTipTable> {
  CareTipUpdateTable(super.table);

  _is.ColumnValue<String, String> tip(String value) => _is.ColumnValue(
    table.tip,
    value,
  );

  _is.ColumnValue<int, int> productId(int value) => _is.ColumnValue(
    table.productId,
    value,
  );
}

class CareTipTable extends _is.Table<int?> {
  CareTipTable({super.tableRelation}) : super(tableName: 'care_tip') {
    updateTable = CareTipUpdateTable(this);
    tip = _is.ColumnString(
      'tip',
      this,
    );
    productId = _is.ColumnInt(
      'productId',
      this,
    );
  }

  late final CareTipUpdateTable updateTable;

  late final _is.ColumnString tip;

  late final _is.ColumnInt productId;

  _ils3gdca.ProductTable? _product;

  _ils3gdca.ProductTable get product {
    if (_product != null) return _product!;
    _product = _is.createRelationTable(
      relationFieldName: 'product',
      field: CareTip.t.productId,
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
    tip,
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

class CareTipInclude extends _is.IncludeObject {
  CareTipInclude._({_ils3gdca.ProductInclude? product}) {
    _product = product;
  }

  _ils3gdca.ProductInclude? _product;

  @override
  Map<String, _is.Include?> get includes => {'product': _product};

  @override
  _is.Table<int?> get table => CareTip.t;
}

class CareTipIncludeList extends _is.IncludeList {
  CareTipIncludeList._({
    _is.WhereExpressionBuilder<CareTipTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CareTip.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CareTip.t;
}

class CareTipRepository {
  const CareTipRepository._();

  final attachRow = const CareTipAttachRowRepository._();

  /// Returns a list of [CareTip]s matching the given query parameters.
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
  Future<List<CareTip>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CareTipTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CareTipTable>? orderBy,
    _is.OrderByListBuilder<CareTipTable>? orderByList,
    _is.Transaction? transaction,
    CareTipInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CareTip>(
      where: where?.call(CareTip.t),
      orderBy: orderBy?.call(CareTip.t),
      orderByList: orderByList?.call(CareTip.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [CareTip] matching the given query parameters.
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
  Future<CareTip?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CareTipTable>? where,
    int? offset,
    _is.OrderByBuilder<CareTipTable>? orderBy,
    _is.OrderByListBuilder<CareTipTable>? orderByList,
    _is.Transaction? transaction,
    CareTipInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CareTip>(
      where: where?.call(CareTip.t),
      orderBy: orderBy?.call(CareTip.t),
      orderByList: orderByList?.call(CareTip.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CareTip] by its [id] or null if no such row exists.
  Future<CareTip?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    CareTipInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CareTip>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CareTip]s in the list and returns the inserted rows.
  ///
  /// The returned [CareTip]s will have their `id` fields set.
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
  Future<List<CareTip>> insert(
    _is.DatabaseSession session,
    List<CareTip> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CareTip>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CareTip] and returns the inserted row.
  ///
  /// The returned [CareTip] will have its `id` field set.
  Future<CareTip> insertRow(
    _is.DatabaseSession session,
    CareTip row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CareTip>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CareTip]s in the list and returns the resulting rows.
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
  /// The returned [CareTip]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CareTip>> upsert(
    _is.DatabaseSession session,
    List<CareTip> rows, {
    required _is.ColumnSelections<CareTipTable> conflictColumns,
    _is.ColumnSelections<CareTipTable>? updateColumns,
    _is.WhereExpressionBuilder<CareTipTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CareTip>(
      rows,
      conflictColumns: conflictColumns(CareTip.t),
      updateColumns: updateColumns?.call(CareTip.t),
      updateWhere: updateWhere?.call(CareTip.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CareTip] and returns the resulting row.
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
  /// The returned [CareTip] will have its `id` field set.
  Future<CareTip?> upsertRow(
    _is.DatabaseSession session,
    CareTip row, {
    required _is.ColumnSelections<CareTipTable> conflictColumns,
    _is.ColumnSelections<CareTipTable>? updateColumns,
    _is.WhereExpressionBuilder<CareTipTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CareTip>(
      row,
      conflictColumns: conflictColumns(CareTip.t),
      updateColumns: updateColumns?.call(CareTip.t),
      updateWhere: updateWhere?.call(CareTip.t),
      transaction: transaction,
    );
  }

  /// Updates all [CareTip]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CareTip>> update(
    _is.DatabaseSession session,
    List<CareTip> rows, {
    _is.ColumnSelections<CareTipTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CareTip>(
      rows,
      columns: columns?.call(CareTip.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CareTip]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CareTip> updateRow(
    _is.DatabaseSession session,
    CareTip row, {
    _is.ColumnSelections<CareTipTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CareTip>(
      row,
      columns: columns?.call(CareTip.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CareTip] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CareTip?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CareTipUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CareTip>(
      id,
      columnValues: columnValues(CareTip.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CareTip]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CareTip>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CareTipUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<CareTipTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CareTipTable>? orderBy,
    _is.OrderByListBuilder<CareTipTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CareTip>(
      columnValues: columnValues(CareTip.t.updateTable),
      where: where(CareTip.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CareTip.t),
      orderByList: orderByList?.call(CareTip.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CareTip]s in the list and returns the deleted rows.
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
  Future<List<CareTip>> delete(
    _is.DatabaseSession session,
    List<CareTip> rows, {
    _is.OrderByBuilder<CareTipTable>? orderBy,
    _is.OrderByListBuilder<CareTipTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CareTip>(
      rows,
      orderBy: orderBy?.call(CareTip.t),
      orderByList: orderByList?.call(CareTip.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CareTip].
  Future<CareTip> deleteRow(
    _is.DatabaseSession session,
    CareTip row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CareTip>(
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
  Future<List<CareTip>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CareTipTable> where,
    _is.OrderByBuilder<CareTipTable>? orderBy,
    _is.OrderByListBuilder<CareTipTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CareTip>(
      where: where(CareTip.t),
      orderBy: orderBy?.call(CareTip.t),
      orderByList: orderByList?.call(CareTip.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CareTipTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CareTip>(
      where: where?.call(CareTip.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CareTip] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CareTipTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CareTip>(
      where: where(CareTip.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class CareTipAttachRowRepository {
  const CareTipAttachRowRepository._();

  /// Creates a relation between the given [CareTip] and [Product]
  /// by setting the [CareTip]'s foreign key `productId` to refer to the [Product].
  Future<void> product(
    _is.DatabaseSession session,
    CareTip careTip,
    _ils3gdca.Product product, {
    _is.Transaction? transaction,
  }) async {
    if (careTip.id == null) {
      throw ArgumentError.notNull('careTip.id');
    }
    if (product.id == null) {
      throw ArgumentError.notNull('product.id');
    }

    var $careTip = careTip.copyWith(productId: product.id);
    await session.db.updateRow<CareTip>(
      $careTip,
      columns: [CareTip.t.productId],
      transaction: transaction,
    );
  }
}
