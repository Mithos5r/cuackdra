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

abstract class CuratedShelf
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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

  static final t = CuratedShelfTable();

  static const db = CuratedShelfRepository._();

  @override
  int? id;

  String slug;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CuratedShelf]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static CuratedShelfInclude include() {
    return CuratedShelfInclude._();
  }

  static CuratedShelfIncludeList includeList({
    _is.WhereExpressionBuilder<CuratedShelfTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CuratedShelfTable>? orderBy,
    _is.OrderByListBuilder<CuratedShelfTable>? orderByList,
    CuratedShelfInclude? include,
  }) {
    return CuratedShelfIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CuratedShelf.t),
      orderByList: orderByList?.call(CuratedShelf.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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

class CuratedShelfUpdateTable extends _is.UpdateTable<CuratedShelfTable> {
  CuratedShelfUpdateTable(super.table);

  _is.ColumnValue<String, String> slug(String value) => _is.ColumnValue(
    table.slug,
    value,
  );
}

class CuratedShelfTable extends _is.Table<int?> {
  CuratedShelfTable({super.tableRelation}) : super(tableName: 'curated_shelf') {
    updateTable = CuratedShelfUpdateTable(this);
    slug = _is.ColumnString(
      'slug',
      this,
    );
  }

  late final CuratedShelfUpdateTable updateTable;

  late final _is.ColumnString slug;

  @override
  List<_is.Column> get columns => [
    id,
    slug,
  ];
}

class CuratedShelfInclude extends _is.IncludeObject {
  CuratedShelfInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CuratedShelf.t;
}

class CuratedShelfIncludeList extends _is.IncludeList {
  CuratedShelfIncludeList._({
    _is.WhereExpressionBuilder<CuratedShelfTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CuratedShelf.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CuratedShelf.t;
}

class CuratedShelfRepository {
  const CuratedShelfRepository._();

  /// Returns a list of [CuratedShelf]s matching the given query parameters.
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
  Future<List<CuratedShelf>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CuratedShelfTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CuratedShelfTable>? orderBy,
    _is.OrderByListBuilder<CuratedShelfTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CuratedShelf>(
      where: where?.call(CuratedShelf.t),
      orderBy: orderBy?.call(CuratedShelf.t),
      orderByList: orderByList?.call(CuratedShelf.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [CuratedShelf] matching the given query parameters.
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
  Future<CuratedShelf?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CuratedShelfTable>? where,
    int? offset,
    _is.OrderByBuilder<CuratedShelfTable>? orderBy,
    _is.OrderByListBuilder<CuratedShelfTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CuratedShelf>(
      where: where?.call(CuratedShelf.t),
      orderBy: orderBy?.call(CuratedShelf.t),
      orderByList: orderByList?.call(CuratedShelf.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CuratedShelf] by its [id] or null if no such row exists.
  Future<CuratedShelf?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CuratedShelf>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CuratedShelf]s in the list and returns the inserted rows.
  ///
  /// The returned [CuratedShelf]s will have their `id` fields set.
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
  Future<List<CuratedShelf>> insert(
    _is.DatabaseSession session,
    List<CuratedShelf> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CuratedShelf>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CuratedShelf] and returns the inserted row.
  ///
  /// The returned [CuratedShelf] will have its `id` field set.
  Future<CuratedShelf> insertRow(
    _is.DatabaseSession session,
    CuratedShelf row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CuratedShelf>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CuratedShelf]s in the list and returns the resulting rows.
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
  /// The returned [CuratedShelf]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CuratedShelf>> upsert(
    _is.DatabaseSession session,
    List<CuratedShelf> rows, {
    required _is.ColumnSelections<CuratedShelfTable> conflictColumns,
    _is.ColumnSelections<CuratedShelfTable>? updateColumns,
    _is.WhereExpressionBuilder<CuratedShelfTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CuratedShelf>(
      rows,
      conflictColumns: conflictColumns(CuratedShelf.t),
      updateColumns: updateColumns?.call(CuratedShelf.t),
      updateWhere: updateWhere?.call(CuratedShelf.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CuratedShelf] and returns the resulting row.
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
  /// The returned [CuratedShelf] will have its `id` field set.
  Future<CuratedShelf?> upsertRow(
    _is.DatabaseSession session,
    CuratedShelf row, {
    required _is.ColumnSelections<CuratedShelfTable> conflictColumns,
    _is.ColumnSelections<CuratedShelfTable>? updateColumns,
    _is.WhereExpressionBuilder<CuratedShelfTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CuratedShelf>(
      row,
      conflictColumns: conflictColumns(CuratedShelf.t),
      updateColumns: updateColumns?.call(CuratedShelf.t),
      updateWhere: updateWhere?.call(CuratedShelf.t),
      transaction: transaction,
    );
  }

  /// Updates all [CuratedShelf]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CuratedShelf>> update(
    _is.DatabaseSession session,
    List<CuratedShelf> rows, {
    _is.ColumnSelections<CuratedShelfTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CuratedShelf>(
      rows,
      columns: columns?.call(CuratedShelf.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CuratedShelf]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CuratedShelf> updateRow(
    _is.DatabaseSession session,
    CuratedShelf row, {
    _is.ColumnSelections<CuratedShelfTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CuratedShelf>(
      row,
      columns: columns?.call(CuratedShelf.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CuratedShelf] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CuratedShelf?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CuratedShelfUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CuratedShelf>(
      id,
      columnValues: columnValues(CuratedShelf.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CuratedShelf]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CuratedShelf>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CuratedShelfUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<CuratedShelfTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CuratedShelfTable>? orderBy,
    _is.OrderByListBuilder<CuratedShelfTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CuratedShelf>(
      columnValues: columnValues(CuratedShelf.t.updateTable),
      where: where(CuratedShelf.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CuratedShelf.t),
      orderByList: orderByList?.call(CuratedShelf.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CuratedShelf]s in the list and returns the deleted rows.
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
  Future<List<CuratedShelf>> delete(
    _is.DatabaseSession session,
    List<CuratedShelf> rows, {
    _is.OrderByBuilder<CuratedShelfTable>? orderBy,
    _is.OrderByListBuilder<CuratedShelfTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CuratedShelf>(
      rows,
      orderBy: orderBy?.call(CuratedShelf.t),
      orderByList: orderByList?.call(CuratedShelf.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CuratedShelf].
  Future<CuratedShelf> deleteRow(
    _is.DatabaseSession session,
    CuratedShelf row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CuratedShelf>(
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
  Future<List<CuratedShelf>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CuratedShelfTable> where,
    _is.OrderByBuilder<CuratedShelfTable>? orderBy,
    _is.OrderByListBuilder<CuratedShelfTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CuratedShelf>(
      where: where(CuratedShelf.t),
      orderBy: orderBy?.call(CuratedShelf.t),
      orderByList: orderByList?.call(CuratedShelf.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CuratedShelfTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CuratedShelf>(
      where: where?.call(CuratedShelf.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CuratedShelf] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CuratedShelfTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CuratedShelf>(
      where: where(CuratedShelf.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
