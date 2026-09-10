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
import '../profile/server_user.dart' as _i2j7teto;

abstract class Favorite
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Favorite._({
    this.id,
    required this.serverUserId,
    this.serverUser,
    required this.productId,
    this.product,
  });

  factory Favorite({
    int? id,
    required int serverUserId,
    _i2j7teto.ServerUser? serverUser,
    required int productId,
    _ils3gdca.Product? product,
  }) = _FavoriteImpl;

  factory Favorite.fromJson(Map<String, dynamic> jsonSerialization) {
    return Favorite(
      id: jsonSerialization['id'] as int?,
      serverUserId: jsonSerialization['serverUserId'] as int,
      serverUser: jsonSerialization['serverUser'] == null
          ? null
          : _ij3vv9tz.Protocol().deserialize<_i2j7teto.ServerUser>(
              jsonSerialization['serverUser'],
            ),
      productId: jsonSerialization['productId'] as int,
      product: jsonSerialization['product'] == null
          ? null
          : _ij3vv9tz.Protocol().deserialize<_ils3gdca.Product>(
              jsonSerialization['product'],
            ),
    );
  }

  static final t = FavoriteTable();

  static const db = FavoriteRepository._();

  @override
  int? id;

  int serverUserId;

  _i2j7teto.ServerUser? serverUser;

  int productId;

  _ils3gdca.Product? product;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Favorite]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Favorite copyWith({
    int? id,
    int? serverUserId,
    _i2j7teto.ServerUser? serverUser,
    int? productId,
    _ils3gdca.Product? product,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Favorite',
      if (id != null) 'id': id,
      'serverUserId': serverUserId,
      if (serverUser != null) 'serverUser': serverUser?.toJson(),
      'productId': productId,
      if (product != null) 'product': product?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Favorite',
      if (id != null) 'id': id,
      'serverUserId': serverUserId,
      if (serverUser != null) 'serverUser': serverUser?.toJsonForProtocol(),
      'productId': productId,
      if (product != null) 'product': product?.toJsonForProtocol(),
    };
  }

  static FavoriteInclude include({
    _i2j7teto.ServerUserInclude? serverUser,
    _ils3gdca.ProductInclude? product,
  }) {
    return FavoriteInclude._(
      serverUser: serverUser,
      product: product,
    );
  }

  static FavoriteIncludeList includeList({
    _is.WhereExpressionBuilder<FavoriteTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FavoriteTable>? orderBy,
    _is.OrderByListBuilder<FavoriteTable>? orderByList,
    FavoriteInclude? include,
  }) {
    return FavoriteIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Favorite.t),
      orderByList: orderByList?.call(Favorite.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FavoriteImpl extends Favorite {
  _FavoriteImpl({
    int? id,
    required int serverUserId,
    _i2j7teto.ServerUser? serverUser,
    required int productId,
    _ils3gdca.Product? product,
  }) : super._(
         id: id,
         serverUserId: serverUserId,
         serverUser: serverUser,
         productId: productId,
         product: product,
       );

  /// Returns a shallow copy of this [Favorite]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Favorite copyWith({
    Object? id = _Undefined,
    int? serverUserId,
    Object? serverUser = _Undefined,
    int? productId,
    Object? product = _Undefined,
  }) {
    return Favorite(
      id: id is int? ? id : this.id,
      serverUserId: serverUserId ?? this.serverUserId,
      serverUser: serverUser is _i2j7teto.ServerUser?
          ? serverUser
          : this.serverUser?.copyWith(),
      productId: productId ?? this.productId,
      product: product is _ils3gdca.Product?
          ? product
          : this.product?.copyWith(),
    );
  }
}

class FavoriteUpdateTable extends _is.UpdateTable<FavoriteTable> {
  FavoriteUpdateTable(super.table);

  _is.ColumnValue<int, int> serverUserId(int value) => _is.ColumnValue(
    table.serverUserId,
    value,
  );

  _is.ColumnValue<int, int> productId(int value) => _is.ColumnValue(
    table.productId,
    value,
  );
}

class FavoriteTable extends _is.Table<int?> {
  FavoriteTable({super.tableRelation}) : super(tableName: 'favorite') {
    updateTable = FavoriteUpdateTable(this);
    serverUserId = _is.ColumnInt(
      'serverUserId',
      this,
    );
    productId = _is.ColumnInt(
      'productId',
      this,
    );
  }

  late final FavoriteUpdateTable updateTable;

  late final _is.ColumnInt serverUserId;

  _i2j7teto.ServerUserTable? _serverUser;

  late final _is.ColumnInt productId;

  _ils3gdca.ProductTable? _product;

  _i2j7teto.ServerUserTable get serverUser {
    if (_serverUser != null) return _serverUser!;
    _serverUser = _is.createRelationTable(
      relationFieldName: 'serverUser',
      field: Favorite.t.serverUserId,
      foreignField: _i2j7teto.ServerUser.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i2j7teto.ServerUserTable(tableRelation: foreignTableRelation),
    );
    return _serverUser!;
  }

  _ils3gdca.ProductTable get product {
    if (_product != null) return _product!;
    _product = _is.createRelationTable(
      relationFieldName: 'product',
      field: Favorite.t.productId,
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
    serverUserId,
    productId,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'serverUser') {
      return serverUser;
    }
    if (relationField == 'product') {
      return product;
    }
    return null;
  }
}

class FavoriteInclude extends _is.IncludeObject {
  FavoriteInclude._({
    _i2j7teto.ServerUserInclude? serverUser,
    _ils3gdca.ProductInclude? product,
  }) {
    _serverUser = serverUser;
    _product = product;
  }

  _i2j7teto.ServerUserInclude? _serverUser;

  _ils3gdca.ProductInclude? _product;

  @override
  Map<String, _is.Include?> get includes => {
    'serverUser': _serverUser,
    'product': _product,
  };

  @override
  _is.Table<int?> get table => Favorite.t;
}

class FavoriteIncludeList extends _is.IncludeList {
  FavoriteIncludeList._({
    _is.WhereExpressionBuilder<FavoriteTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Favorite.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Favorite.t;
}

class FavoriteRepository {
  const FavoriteRepository._();

  final attachRow = const FavoriteAttachRowRepository._();

  /// Returns a list of [Favorite]s matching the given query parameters.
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
  Future<List<Favorite>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FavoriteTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FavoriteTable>? orderBy,
    _is.OrderByListBuilder<FavoriteTable>? orderByList,
    _is.Transaction? transaction,
    FavoriteInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Favorite>(
      where: where?.call(Favorite.t),
      orderBy: orderBy?.call(Favorite.t),
      orderByList: orderByList?.call(Favorite.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [Favorite] matching the given query parameters.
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
  Future<Favorite?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FavoriteTable>? where,
    int? offset,
    _is.OrderByBuilder<FavoriteTable>? orderBy,
    _is.OrderByListBuilder<FavoriteTable>? orderByList,
    _is.Transaction? transaction,
    FavoriteInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Favorite>(
      where: where?.call(Favorite.t),
      orderBy: orderBy?.call(Favorite.t),
      orderByList: orderByList?.call(Favorite.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Favorite] by its [id] or null if no such row exists.
  Future<Favorite?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    FavoriteInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Favorite>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Favorite]s in the list and returns the inserted rows.
  ///
  /// The returned [Favorite]s will have their `id` fields set.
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
  Future<List<Favorite>> insert(
    _is.DatabaseSession session,
    List<Favorite> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Favorite>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Favorite] and returns the inserted row.
  ///
  /// The returned [Favorite] will have its `id` field set.
  Future<Favorite> insertRow(
    _is.DatabaseSession session,
    Favorite row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Favorite>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Favorite]s in the list and returns the resulting rows.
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
  /// The returned [Favorite]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Favorite>> upsert(
    _is.DatabaseSession session,
    List<Favorite> rows, {
    required _is.ColumnSelections<FavoriteTable> conflictColumns,
    _is.ColumnSelections<FavoriteTable>? updateColumns,
    _is.WhereExpressionBuilder<FavoriteTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Favorite>(
      rows,
      conflictColumns: conflictColumns(Favorite.t),
      updateColumns: updateColumns?.call(Favorite.t),
      updateWhere: updateWhere?.call(Favorite.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Favorite] and returns the resulting row.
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
  /// The returned [Favorite] will have its `id` field set.
  Future<Favorite?> upsertRow(
    _is.DatabaseSession session,
    Favorite row, {
    required _is.ColumnSelections<FavoriteTable> conflictColumns,
    _is.ColumnSelections<FavoriteTable>? updateColumns,
    _is.WhereExpressionBuilder<FavoriteTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Favorite>(
      row,
      conflictColumns: conflictColumns(Favorite.t),
      updateColumns: updateColumns?.call(Favorite.t),
      updateWhere: updateWhere?.call(Favorite.t),
      transaction: transaction,
    );
  }

  /// Updates all [Favorite]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Favorite>> update(
    _is.DatabaseSession session,
    List<Favorite> rows, {
    _is.ColumnSelections<FavoriteTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Favorite>(
      rows,
      columns: columns?.call(Favorite.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Favorite]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Favorite> updateRow(
    _is.DatabaseSession session,
    Favorite row, {
    _is.ColumnSelections<FavoriteTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Favorite>(
      row,
      columns: columns?.call(Favorite.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Favorite] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Favorite?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<FavoriteUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Favorite>(
      id,
      columnValues: columnValues(Favorite.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Favorite]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Favorite>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<FavoriteUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<FavoriteTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FavoriteTable>? orderBy,
    _is.OrderByListBuilder<FavoriteTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Favorite>(
      columnValues: columnValues(Favorite.t.updateTable),
      where: where(Favorite.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Favorite.t),
      orderByList: orderByList?.call(Favorite.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Favorite]s in the list and returns the deleted rows.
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
  Future<List<Favorite>> delete(
    _is.DatabaseSession session,
    List<Favorite> rows, {
    _is.OrderByBuilder<FavoriteTable>? orderBy,
    _is.OrderByListBuilder<FavoriteTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Favorite>(
      rows,
      orderBy: orderBy?.call(Favorite.t),
      orderByList: orderByList?.call(Favorite.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Favorite].
  Future<Favorite> deleteRow(
    _is.DatabaseSession session,
    Favorite row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Favorite>(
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
  Future<List<Favorite>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<FavoriteTable> where,
    _is.OrderByBuilder<FavoriteTable>? orderBy,
    _is.OrderByListBuilder<FavoriteTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Favorite>(
      where: where(Favorite.t),
      orderBy: orderBy?.call(Favorite.t),
      orderByList: orderByList?.call(Favorite.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FavoriteTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Favorite>(
      where: where?.call(Favorite.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Favorite] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<FavoriteTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Favorite>(
      where: where(Favorite.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class FavoriteAttachRowRepository {
  const FavoriteAttachRowRepository._();

  /// Creates a relation between the given [Favorite] and [ServerUser]
  /// by setting the [Favorite]'s foreign key `serverUserId` to refer to the [ServerUser].
  Future<void> serverUser(
    _is.DatabaseSession session,
    Favorite favorite,
    _i2j7teto.ServerUser serverUser, {
    _is.Transaction? transaction,
  }) async {
    if (favorite.id == null) {
      throw ArgumentError.notNull('favorite.id');
    }
    if (serverUser.id == null) {
      throw ArgumentError.notNull('serverUser.id');
    }

    var $favorite = favorite.copyWith(serverUserId: serverUser.id);
    await session.db.updateRow<Favorite>(
      $favorite,
      columns: [Favorite.t.serverUserId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [Favorite] and [Product]
  /// by setting the [Favorite]'s foreign key `productId` to refer to the [Product].
  Future<void> product(
    _is.DatabaseSession session,
    Favorite favorite,
    _ils3gdca.Product product, {
    _is.Transaction? transaction,
  }) async {
    if (favorite.id == null) {
      throw ArgumentError.notNull('favorite.id');
    }
    if (product.id == null) {
      throw ArgumentError.notNull('product.id');
    }

    var $favorite = favorite.copyWith(productId: product.id);
    await session.db.updateRow<Favorite>(
      $favorite,
      columns: [Favorite.t.productId],
      transaction: transaction,
    );
  }
}
