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

abstract class PendingRegistration
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  PendingRegistration._({
    this.id,
    required this.token,
    required this.accountRequestId,
    required this.email,
    required this.password,
    required this.name,
    required this.createdAt,
  });

  factory PendingRegistration({
    int? id,
    required String token,
    required _is.UuidValue accountRequestId,
    required String email,
    required String password,
    required String name,
    required DateTime createdAt,
  }) = _PendingRegistrationImpl;

  factory PendingRegistration.fromJson(Map<String, dynamic> jsonSerialization) {
    return PendingRegistration(
      id: jsonSerialization['id'] as int?,
      token: jsonSerialization['token'] as String,
      accountRequestId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['accountRequestId'],
      ),
      email: jsonSerialization['email'] as String,
      password: jsonSerialization['password'] as String,
      name: jsonSerialization['name'] as String,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = PendingRegistrationTable();

  static const db = PendingRegistrationRepository._();

  @override
  int? id;

  String token;

  _is.UuidValue accountRequestId;

  String email;

  String password;

  String name;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [PendingRegistration]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  PendingRegistration copyWith({
    int? id,
    String? token,
    _is.UuidValue? accountRequestId,
    String? email,
    String? password,
    String? name,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PendingRegistration',
      if (id != null) 'id': id,
      'token': token,
      'accountRequestId': accountRequestId.toJson(),
      'email': email,
      'password': password,
      'name': name,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PendingRegistration',
      if (id != null) 'id': id,
      'token': token,
      'accountRequestId': accountRequestId.toJson(),
      'email': email,
      'password': password,
      'name': name,
      'createdAt': createdAt.toJson(),
    };
  }

  static PendingRegistrationInclude include() {
    return PendingRegistrationInclude._();
  }

  static PendingRegistrationIncludeList includeList({
    _is.WhereExpressionBuilder<PendingRegistrationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PendingRegistrationTable>? orderBy,
    _is.OrderByListBuilder<PendingRegistrationTable>? orderByList,
    PendingRegistrationInclude? include,
  }) {
    return PendingRegistrationIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PendingRegistration.t),
      orderByList: orderByList?.call(PendingRegistration.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PendingRegistrationImpl extends PendingRegistration {
  _PendingRegistrationImpl({
    int? id,
    required String token,
    required _is.UuidValue accountRequestId,
    required String email,
    required String password,
    required String name,
    required DateTime createdAt,
  }) : super._(
         id: id,
         token: token,
         accountRequestId: accountRequestId,
         email: email,
         password: password,
         name: name,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [PendingRegistration]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  PendingRegistration copyWith({
    Object? id = _Undefined,
    String? token,
    _is.UuidValue? accountRequestId,
    String? email,
    String? password,
    String? name,
    DateTime? createdAt,
  }) {
    return PendingRegistration(
      id: id is int? ? id : this.id,
      token: token ?? this.token,
      accountRequestId: accountRequestId ?? this.accountRequestId,
      email: email ?? this.email,
      password: password ?? this.password,
      name: name ?? this.name,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class PendingRegistrationUpdateTable
    extends _is.UpdateTable<PendingRegistrationTable> {
  PendingRegistrationUpdateTable(super.table);

  _is.ColumnValue<String, String> token(String value) => _is.ColumnValue(
    table.token,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> accountRequestId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.accountRequestId,
    value,
  );

  _is.ColumnValue<String, String> email(String value) => _is.ColumnValue(
    table.email,
    value,
  );

  _is.ColumnValue<String, String> password(String value) => _is.ColumnValue(
    table.password,
    value,
  );

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class PendingRegistrationTable extends _is.Table<int?> {
  PendingRegistrationTable({super.tableRelation})
    : super(tableName: 'pending_registration') {
    updateTable = PendingRegistrationUpdateTable(this);
    token = _is.ColumnString(
      'token',
      this,
    );
    accountRequestId = _is.ColumnUuid(
      'accountRequestId',
      this,
    );
    email = _is.ColumnString(
      'email',
      this,
    );
    password = _is.ColumnString(
      'password',
      this,
    );
    name = _is.ColumnString(
      'name',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final PendingRegistrationUpdateTable updateTable;

  late final _is.ColumnString token;

  late final _is.ColumnUuid accountRequestId;

  late final _is.ColumnString email;

  late final _is.ColumnString password;

  late final _is.ColumnString name;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    token,
    accountRequestId,
    email,
    password,
    name,
    createdAt,
  ];
}

class PendingRegistrationInclude extends _is.IncludeObject {
  PendingRegistrationInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => PendingRegistration.t;
}

class PendingRegistrationIncludeList extends _is.IncludeList {
  PendingRegistrationIncludeList._({
    _is.WhereExpressionBuilder<PendingRegistrationTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(PendingRegistration.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => PendingRegistration.t;
}

class PendingRegistrationRepository {
  const PendingRegistrationRepository._();

  /// Returns a list of [PendingRegistration]s matching the given query parameters.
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
  Future<List<PendingRegistration>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PendingRegistrationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PendingRegistrationTable>? orderBy,
    _is.OrderByListBuilder<PendingRegistrationTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<PendingRegistration>(
      where: where?.call(PendingRegistration.t),
      orderBy: orderBy?.call(PendingRegistration.t),
      orderByList: orderByList?.call(PendingRegistration.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [PendingRegistration] matching the given query parameters.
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
  Future<PendingRegistration?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PendingRegistrationTable>? where,
    int? offset,
    _is.OrderByBuilder<PendingRegistrationTable>? orderBy,
    _is.OrderByListBuilder<PendingRegistrationTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<PendingRegistration>(
      where: where?.call(PendingRegistration.t),
      orderBy: orderBy?.call(PendingRegistration.t),
      orderByList: orderByList?.call(PendingRegistration.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [PendingRegistration] by its [id] or null if no such row exists.
  Future<PendingRegistration?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<PendingRegistration>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [PendingRegistration]s in the list and returns the inserted rows.
  ///
  /// The returned [PendingRegistration]s will have their `id` fields set.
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
  Future<List<PendingRegistration>> insert(
    _is.DatabaseSession session,
    List<PendingRegistration> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<PendingRegistration>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [PendingRegistration] and returns the inserted row.
  ///
  /// The returned [PendingRegistration] will have its `id` field set.
  Future<PendingRegistration> insertRow(
    _is.DatabaseSession session,
    PendingRegistration row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<PendingRegistration>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [PendingRegistration]s in the list and returns the resulting rows.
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
  /// The returned [PendingRegistration]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PendingRegistration>> upsert(
    _is.DatabaseSession session,
    List<PendingRegistration> rows, {
    required _is.ColumnSelections<PendingRegistrationTable> conflictColumns,
    _is.ColumnSelections<PendingRegistrationTable>? updateColumns,
    _is.WhereExpressionBuilder<PendingRegistrationTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<PendingRegistration>(
      rows,
      conflictColumns: conflictColumns(PendingRegistration.t),
      updateColumns: updateColumns?.call(PendingRegistration.t),
      updateWhere: updateWhere?.call(PendingRegistration.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [PendingRegistration] and returns the resulting row.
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
  /// The returned [PendingRegistration] will have its `id` field set.
  Future<PendingRegistration?> upsertRow(
    _is.DatabaseSession session,
    PendingRegistration row, {
    required _is.ColumnSelections<PendingRegistrationTable> conflictColumns,
    _is.ColumnSelections<PendingRegistrationTable>? updateColumns,
    _is.WhereExpressionBuilder<PendingRegistrationTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<PendingRegistration>(
      row,
      conflictColumns: conflictColumns(PendingRegistration.t),
      updateColumns: updateColumns?.call(PendingRegistration.t),
      updateWhere: updateWhere?.call(PendingRegistration.t),
      transaction: transaction,
    );
  }

  /// Updates all [PendingRegistration]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PendingRegistration>> update(
    _is.DatabaseSession session,
    List<PendingRegistration> rows, {
    _is.ColumnSelections<PendingRegistrationTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<PendingRegistration>(
      rows,
      columns: columns?.call(PendingRegistration.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [PendingRegistration]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<PendingRegistration> updateRow(
    _is.DatabaseSession session,
    PendingRegistration row, {
    _is.ColumnSelections<PendingRegistrationTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<PendingRegistration>(
      row,
      columns: columns?.call(PendingRegistration.t),
      transaction: transaction,
    );
  }

  /// Updates a single [PendingRegistration] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<PendingRegistration?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<PendingRegistrationUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<PendingRegistration>(
      id,
      columnValues: columnValues(PendingRegistration.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [PendingRegistration]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PendingRegistration>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<PendingRegistrationUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<PendingRegistrationTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PendingRegistrationTable>? orderBy,
    _is.OrderByListBuilder<PendingRegistrationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<PendingRegistration>(
      columnValues: columnValues(PendingRegistration.t.updateTable),
      where: where(PendingRegistration.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PendingRegistration.t),
      orderByList: orderByList?.call(PendingRegistration.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [PendingRegistration]s in the list and returns the deleted rows.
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
  Future<List<PendingRegistration>> delete(
    _is.DatabaseSession session,
    List<PendingRegistration> rows, {
    _is.OrderByBuilder<PendingRegistrationTable>? orderBy,
    _is.OrderByListBuilder<PendingRegistrationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<PendingRegistration>(
      rows,
      orderBy: orderBy?.call(PendingRegistration.t),
      orderByList: orderByList?.call(PendingRegistration.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [PendingRegistration].
  Future<PendingRegistration> deleteRow(
    _is.DatabaseSession session,
    PendingRegistration row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<PendingRegistration>(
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
  Future<List<PendingRegistration>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PendingRegistrationTable> where,
    _is.OrderByBuilder<PendingRegistrationTable>? orderBy,
    _is.OrderByListBuilder<PendingRegistrationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<PendingRegistration>(
      where: where(PendingRegistration.t),
      orderBy: orderBy?.call(PendingRegistration.t),
      orderByList: orderByList?.call(PendingRegistration.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PendingRegistrationTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<PendingRegistration>(
      where: where?.call(PendingRegistration.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [PendingRegistration] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PendingRegistrationTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<PendingRegistration>(
      where: where(PendingRegistration.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
