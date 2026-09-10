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
import 'package:serverpod/serverpod.dart' as _is;

abstract class LoyaltyReward
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  LoyaltyReward._({
    this.id,
    required this.name,
    required this.cuacksCost,
    required this.imageUrl,
  });

  factory LoyaltyReward({
    int? id,
    required String name,
    required int cuacksCost,
    required String imageUrl,
  }) = _LoyaltyRewardImpl;

  factory LoyaltyReward.fromJson(Map<String, dynamic> jsonSerialization) {
    return LoyaltyReward(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      cuacksCost: jsonSerialization['cuacksCost'] as int,
      imageUrl: jsonSerialization['imageUrl'] as String,
    );
  }

  static final t = LoyaltyRewardTable();

  static const db = LoyaltyRewardRepository._();

  @override
  int? id;

  String name;

  int cuacksCost;

  String imageUrl;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [LoyaltyReward]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  LoyaltyReward copyWith({
    int? id,
    String? name,
    int? cuacksCost,
    String? imageUrl,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LoyaltyReward',
      if (id != null) 'id': id,
      'name': name,
      'cuacksCost': cuacksCost,
      'imageUrl': imageUrl,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LoyaltyReward',
      if (id != null) 'id': id,
      'name': name,
      'cuacksCost': cuacksCost,
      'imageUrl': imageUrl,
    };
  }

  static LoyaltyRewardInclude include() {
    return LoyaltyRewardInclude._();
  }

  static LoyaltyRewardIncludeList includeList({
    _is.WhereExpressionBuilder<LoyaltyRewardTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LoyaltyRewardTable>? orderBy,
    _is.OrderByListBuilder<LoyaltyRewardTable>? orderByList,
    LoyaltyRewardInclude? include,
  }) {
    return LoyaltyRewardIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(LoyaltyReward.t),
      orderByList: orderByList?.call(LoyaltyReward.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _LoyaltyRewardImpl extends LoyaltyReward {
  _LoyaltyRewardImpl({
    int? id,
    required String name,
    required int cuacksCost,
    required String imageUrl,
  }) : super._(
         id: id,
         name: name,
         cuacksCost: cuacksCost,
         imageUrl: imageUrl,
       );

  /// Returns a shallow copy of this [LoyaltyReward]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  LoyaltyReward copyWith({
    Object? id = _Undefined,
    String? name,
    int? cuacksCost,
    String? imageUrl,
  }) {
    return LoyaltyReward(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      cuacksCost: cuacksCost ?? this.cuacksCost,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }
}

class LoyaltyRewardUpdateTable extends _is.UpdateTable<LoyaltyRewardTable> {
  LoyaltyRewardUpdateTable(super.table);

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<int, int> cuacksCost(int value) => _is.ColumnValue(
    table.cuacksCost,
    value,
  );

  _is.ColumnValue<String, String> imageUrl(String value) => _is.ColumnValue(
    table.imageUrl,
    value,
  );
}

class LoyaltyRewardTable extends _is.Table<int?> {
  LoyaltyRewardTable({super.tableRelation})
    : super(tableName: 'loyalty_reward') {
    updateTable = LoyaltyRewardUpdateTable(this);
    name = _is.ColumnString(
      'name',
      this,
    );
    cuacksCost = _is.ColumnInt(
      'cuacksCost',
      this,
    );
    imageUrl = _is.ColumnString(
      'imageUrl',
      this,
    );
  }

  late final LoyaltyRewardUpdateTable updateTable;

  late final _is.ColumnString name;

  late final _is.ColumnInt cuacksCost;

  late final _is.ColumnString imageUrl;

  @override
  List<_is.Column> get columns => [
    id,
    name,
    cuacksCost,
    imageUrl,
  ];
}

class LoyaltyRewardInclude extends _is.IncludeObject {
  LoyaltyRewardInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => LoyaltyReward.t;
}

class LoyaltyRewardIncludeList extends _is.IncludeList {
  LoyaltyRewardIncludeList._({
    _is.WhereExpressionBuilder<LoyaltyRewardTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(LoyaltyReward.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => LoyaltyReward.t;
}

class LoyaltyRewardRepository {
  const LoyaltyRewardRepository._();

  /// Returns a list of [LoyaltyReward]s matching the given query parameters.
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
  Future<List<LoyaltyReward>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LoyaltyRewardTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LoyaltyRewardTable>? orderBy,
    _is.OrderByListBuilder<LoyaltyRewardTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<LoyaltyReward>(
      where: where?.call(LoyaltyReward.t),
      orderBy: orderBy?.call(LoyaltyReward.t),
      orderByList: orderByList?.call(LoyaltyReward.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [LoyaltyReward] matching the given query parameters.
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
  Future<LoyaltyReward?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LoyaltyRewardTable>? where,
    int? offset,
    _is.OrderByBuilder<LoyaltyRewardTable>? orderBy,
    _is.OrderByListBuilder<LoyaltyRewardTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<LoyaltyReward>(
      where: where?.call(LoyaltyReward.t),
      orderBy: orderBy?.call(LoyaltyReward.t),
      orderByList: orderByList?.call(LoyaltyReward.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [LoyaltyReward] by its [id] or null if no such row exists.
  Future<LoyaltyReward?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<LoyaltyReward>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [LoyaltyReward]s in the list and returns the inserted rows.
  ///
  /// The returned [LoyaltyReward]s will have their `id` fields set.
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
  Future<List<LoyaltyReward>> insert(
    _is.DatabaseSession session,
    List<LoyaltyReward> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<LoyaltyReward>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [LoyaltyReward] and returns the inserted row.
  ///
  /// The returned [LoyaltyReward] will have its `id` field set.
  Future<LoyaltyReward> insertRow(
    _is.DatabaseSession session,
    LoyaltyReward row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<LoyaltyReward>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [LoyaltyReward]s in the list and returns the resulting rows.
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
  /// The returned [LoyaltyReward]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LoyaltyReward>> upsert(
    _is.DatabaseSession session,
    List<LoyaltyReward> rows, {
    required _is.ColumnSelections<LoyaltyRewardTable> conflictColumns,
    _is.ColumnSelections<LoyaltyRewardTable>? updateColumns,
    _is.WhereExpressionBuilder<LoyaltyRewardTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<LoyaltyReward>(
      rows,
      conflictColumns: conflictColumns(LoyaltyReward.t),
      updateColumns: updateColumns?.call(LoyaltyReward.t),
      updateWhere: updateWhere?.call(LoyaltyReward.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [LoyaltyReward] and returns the resulting row.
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
  /// The returned [LoyaltyReward] will have its `id` field set.
  Future<LoyaltyReward?> upsertRow(
    _is.DatabaseSession session,
    LoyaltyReward row, {
    required _is.ColumnSelections<LoyaltyRewardTable> conflictColumns,
    _is.ColumnSelections<LoyaltyRewardTable>? updateColumns,
    _is.WhereExpressionBuilder<LoyaltyRewardTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<LoyaltyReward>(
      row,
      conflictColumns: conflictColumns(LoyaltyReward.t),
      updateColumns: updateColumns?.call(LoyaltyReward.t),
      updateWhere: updateWhere?.call(LoyaltyReward.t),
      transaction: transaction,
    );
  }

  /// Updates all [LoyaltyReward]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LoyaltyReward>> update(
    _is.DatabaseSession session,
    List<LoyaltyReward> rows, {
    _is.ColumnSelections<LoyaltyRewardTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<LoyaltyReward>(
      rows,
      columns: columns?.call(LoyaltyReward.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [LoyaltyReward]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<LoyaltyReward> updateRow(
    _is.DatabaseSession session,
    LoyaltyReward row, {
    _is.ColumnSelections<LoyaltyRewardTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<LoyaltyReward>(
      row,
      columns: columns?.call(LoyaltyReward.t),
      transaction: transaction,
    );
  }

  /// Updates a single [LoyaltyReward] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<LoyaltyReward?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<LoyaltyRewardUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<LoyaltyReward>(
      id,
      columnValues: columnValues(LoyaltyReward.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [LoyaltyReward]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LoyaltyReward>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<LoyaltyRewardUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<LoyaltyRewardTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LoyaltyRewardTable>? orderBy,
    _is.OrderByListBuilder<LoyaltyRewardTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<LoyaltyReward>(
      columnValues: columnValues(LoyaltyReward.t.updateTable),
      where: where(LoyaltyReward.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(LoyaltyReward.t),
      orderByList: orderByList?.call(LoyaltyReward.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [LoyaltyReward]s in the list and returns the deleted rows.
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
  Future<List<LoyaltyReward>> delete(
    _is.DatabaseSession session,
    List<LoyaltyReward> rows, {
    _is.OrderByBuilder<LoyaltyRewardTable>? orderBy,
    _is.OrderByListBuilder<LoyaltyRewardTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<LoyaltyReward>(
      rows,
      orderBy: orderBy?.call(LoyaltyReward.t),
      orderByList: orderByList?.call(LoyaltyReward.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [LoyaltyReward].
  Future<LoyaltyReward> deleteRow(
    _is.DatabaseSession session,
    LoyaltyReward row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<LoyaltyReward>(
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
  Future<List<LoyaltyReward>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<LoyaltyRewardTable> where,
    _is.OrderByBuilder<LoyaltyRewardTable>? orderBy,
    _is.OrderByListBuilder<LoyaltyRewardTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<LoyaltyReward>(
      where: where(LoyaltyReward.t),
      orderBy: orderBy?.call(LoyaltyReward.t),
      orderByList: orderByList?.call(LoyaltyReward.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LoyaltyRewardTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<LoyaltyReward>(
      where: where?.call(LoyaltyReward.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [LoyaltyReward] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<LoyaltyRewardTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<LoyaltyReward>(
      where: where(LoyaltyReward.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
