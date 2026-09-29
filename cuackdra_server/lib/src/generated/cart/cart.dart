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
import '../profile/server_user.dart' as _i2j7teto;

abstract class Cart implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Cart._({
    this.id,
    this.serverUserId,
    this.serverUser,
    this.anonymousId,
  });

  factory Cart({
    int? id,
    int? serverUserId,
    _i2j7teto.ServerUser? serverUser,
    String? anonymousId,
  }) = _CartImpl;

  factory Cart.fromJson(Map<String, dynamic> jsonSerialization) {
    return Cart(
      id: jsonSerialization['id'] as int?,
      serverUserId: jsonSerialization['serverUserId'] as int?,
      serverUser: jsonSerialization['serverUser'] == null
          ? null
          : _ij3vv9tz.Protocol().deserialize<_i2j7teto.ServerUser>(
              jsonSerialization['serverUser'],
            ),
      anonymousId: jsonSerialization['anonymousId'] as String?,
    );
  }

  static final t = CartTable();

  static const db = CartRepository._();

  @override
  int? id;

  int? serverUserId;

  _i2j7teto.ServerUser? serverUser;

  String? anonymousId;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Cart]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Cart copyWith({
    int? id,
    int? serverUserId,
    _i2j7teto.ServerUser? serverUser,
    String? anonymousId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Cart',
      if (id != null) 'id': id,
      if (serverUserId != null) 'serverUserId': serverUserId,
      if (serverUser != null) 'serverUser': serverUser?.toJson(),
      if (anonymousId != null) 'anonymousId': anonymousId,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Cart',
      if (id != null) 'id': id,
      if (serverUserId != null) 'serverUserId': serverUserId,
      if (serverUser != null) 'serverUser': serverUser?.toJsonForProtocol(),
      if (anonymousId != null) 'anonymousId': anonymousId,
    };
  }

  static CartInclude include({_i2j7teto.ServerUserInclude? serverUser}) {
    return CartInclude._(serverUser: serverUser);
  }

  static CartIncludeList includeList({
    _is.WhereExpressionBuilder<CartTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CartTable>? orderBy,
    _is.OrderByListBuilder<CartTable>? orderByList,
    CartInclude? include,
  }) {
    return CartIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Cart.t),
      orderByList: orderByList?.call(Cart.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CartImpl extends Cart {
  _CartImpl({
    int? id,
    int? serverUserId,
    _i2j7teto.ServerUser? serverUser,
    String? anonymousId,
  }) : super._(
         id: id,
         serverUserId: serverUserId,
         serverUser: serverUser,
         anonymousId: anonymousId,
       );

  /// Returns a shallow copy of this [Cart]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Cart copyWith({
    Object? id = _Undefined,
    Object? serverUserId = _Undefined,
    Object? serverUser = _Undefined,
    Object? anonymousId = _Undefined,
  }) {
    return Cart(
      id: id is int? ? id : this.id,
      serverUserId: serverUserId is int? ? serverUserId : this.serverUserId,
      serverUser: serverUser is _i2j7teto.ServerUser?
          ? serverUser
          : this.serverUser?.copyWith(),
      anonymousId: anonymousId is String? ? anonymousId : this.anonymousId,
    );
  }
}

class CartUpdateTable extends _is.UpdateTable<CartTable> {
  CartUpdateTable(super.table);

  _is.ColumnValue<int, int> serverUserId(int? value) => _is.ColumnValue(
    table.serverUserId,
    value,
  );

  _is.ColumnValue<String, String> anonymousId(String? value) => _is.ColumnValue(
    table.anonymousId,
    value,
  );
}

class CartTable extends _is.Table<int?> {
  CartTable({super.tableRelation}) : super(tableName: 'cart') {
    updateTable = CartUpdateTable(this);
    serverUserId = _is.ColumnInt(
      'serverUserId',
      this,
    );
    anonymousId = _is.ColumnString(
      'anonymousId',
      this,
    );
  }

  late final CartUpdateTable updateTable;

  late final _is.ColumnInt serverUserId;

  _i2j7teto.ServerUserTable? _serverUser;

  late final _is.ColumnString anonymousId;

  _i2j7teto.ServerUserTable get serverUser {
    if (_serverUser != null) return _serverUser!;
    _serverUser = _is.createRelationTable(
      relationFieldName: 'serverUser',
      field: Cart.t.serverUserId,
      foreignField: _i2j7teto.ServerUser.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i2j7teto.ServerUserTable(tableRelation: foreignTableRelation),
    );
    return _serverUser!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    serverUserId,
    anonymousId,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'serverUser') {
      return serverUser;
    }
    return null;
  }
}

class CartInclude extends _is.IncludeObject {
  CartInclude._({_i2j7teto.ServerUserInclude? serverUser}) {
    _serverUser = serverUser;
  }

  _i2j7teto.ServerUserInclude? _serverUser;

  @override
  Map<String, _is.Include?> get includes => {'serverUser': _serverUser};

  @override
  _is.Table<int?> get table => Cart.t;
}

class CartIncludeList extends _is.IncludeList {
  CartIncludeList._({
    _is.WhereExpressionBuilder<CartTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Cart.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Cart.t;
}

class CartRepository {
  const CartRepository._();

  final attachRow = const CartAttachRowRepository._();

  final detachRow = const CartDetachRowRepository._();

  /// Returns a list of [Cart]s matching the given query parameters.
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
  Future<List<Cart>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CartTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CartTable>? orderBy,
    _is.OrderByListBuilder<CartTable>? orderByList,
    _is.Transaction? transaction,
    CartInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Cart>(
      where: where?.call(Cart.t),
      orderBy: orderBy?.call(Cart.t),
      orderByList: orderByList?.call(Cart.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [Cart] matching the given query parameters.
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
  Future<Cart?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CartTable>? where,
    int? offset,
    _is.OrderByBuilder<CartTable>? orderBy,
    _is.OrderByListBuilder<CartTable>? orderByList,
    _is.Transaction? transaction,
    CartInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Cart>(
      where: where?.call(Cart.t),
      orderBy: orderBy?.call(Cart.t),
      orderByList: orderByList?.call(Cart.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Cart] by its [id] or null if no such row exists.
  Future<Cart?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    CartInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Cart>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Cart]s in the list and returns the inserted rows.
  ///
  /// The returned [Cart]s will have their `id` fields set.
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
  Future<List<Cart>> insert(
    _is.DatabaseSession session,
    List<Cart> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Cart>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Cart] and returns the inserted row.
  ///
  /// The returned [Cart] will have its `id` field set.
  Future<Cart> insertRow(
    _is.DatabaseSession session,
    Cart row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Cart>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Cart]s in the list and returns the resulting rows.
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
  /// The returned [Cart]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Cart>> upsert(
    _is.DatabaseSession session,
    List<Cart> rows, {
    required _is.ColumnSelections<CartTable> conflictColumns,
    _is.ColumnSelections<CartTable>? updateColumns,
    _is.WhereExpressionBuilder<CartTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Cart>(
      rows,
      conflictColumns: conflictColumns(Cart.t),
      updateColumns: updateColumns?.call(Cart.t),
      updateWhere: updateWhere?.call(Cart.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Cart] and returns the resulting row.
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
  /// The returned [Cart] will have its `id` field set.
  Future<Cart?> upsertRow(
    _is.DatabaseSession session,
    Cart row, {
    required _is.ColumnSelections<CartTable> conflictColumns,
    _is.ColumnSelections<CartTable>? updateColumns,
    _is.WhereExpressionBuilder<CartTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Cart>(
      row,
      conflictColumns: conflictColumns(Cart.t),
      updateColumns: updateColumns?.call(Cart.t),
      updateWhere: updateWhere?.call(Cart.t),
      transaction: transaction,
    );
  }

  /// Updates all [Cart]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Cart>> update(
    _is.DatabaseSession session,
    List<Cart> rows, {
    _is.ColumnSelections<CartTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Cart>(
      rows,
      columns: columns?.call(Cart.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Cart]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Cart> updateRow(
    _is.DatabaseSession session,
    Cart row, {
    _is.ColumnSelections<CartTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Cart>(
      row,
      columns: columns?.call(Cart.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Cart] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Cart?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CartUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Cart>(
      id,
      columnValues: columnValues(Cart.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Cart]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Cart>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CartUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<CartTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CartTable>? orderBy,
    _is.OrderByListBuilder<CartTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Cart>(
      columnValues: columnValues(Cart.t.updateTable),
      where: where(Cart.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Cart.t),
      orderByList: orderByList?.call(Cart.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Cart]s in the list and returns the deleted rows.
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
  Future<List<Cart>> delete(
    _is.DatabaseSession session,
    List<Cart> rows, {
    _is.OrderByBuilder<CartTable>? orderBy,
    _is.OrderByListBuilder<CartTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Cart>(
      rows,
      orderBy: orderBy?.call(Cart.t),
      orderByList: orderByList?.call(Cart.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Cart].
  Future<Cart> deleteRow(
    _is.DatabaseSession session,
    Cart row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Cart>(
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
  Future<List<Cart>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CartTable> where,
    _is.OrderByBuilder<CartTable>? orderBy,
    _is.OrderByListBuilder<CartTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Cart>(
      where: where(Cart.t),
      orderBy: orderBy?.call(Cart.t),
      orderByList: orderByList?.call(Cart.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CartTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Cart>(
      where: where?.call(Cart.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Cart] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CartTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Cart>(
      where: where(Cart.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class CartAttachRowRepository {
  const CartAttachRowRepository._();

  /// Creates a relation between the given [Cart] and [ServerUser]
  /// by setting the [Cart]'s foreign key `serverUserId` to refer to the [ServerUser].
  Future<void> serverUser(
    _is.DatabaseSession session,
    Cart cart,
    _i2j7teto.ServerUser serverUser, {
    _is.Transaction? transaction,
  }) async {
    if (cart.id == null) {
      throw ArgumentError.notNull('cart.id');
    }
    if (serverUser.id == null) {
      throw ArgumentError.notNull('serverUser.id');
    }

    var $cart = cart.copyWith(serverUserId: serverUser.id);
    await session.db.updateRow<Cart>(
      $cart,
      columns: [Cart.t.serverUserId],
      transaction: transaction,
    );
  }
}

class CartDetachRowRepository {
  const CartDetachRowRepository._();

  /// Detaches the relation between this [Cart] and the [ServerUser] set in `serverUser`
  /// by setting the [Cart]'s foreign key `serverUserId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> serverUser(
    _is.DatabaseSession session,
    Cart cart, {
    _is.Transaction? transaction,
  }) async {
    if (cart.id == null) {
      throw ArgumentError.notNull('cart.id');
    }

    var $cart = cart.copyWith(serverUserId: null);
    await session.db.updateRow<Cart>(
      $cart,
      columns: [Cart.t.serverUserId],
      transaction: transaction,
    );
  }
}
