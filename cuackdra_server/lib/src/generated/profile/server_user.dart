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
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;

abstract class ServerUser
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ServerUser._({
    this.id,
    required this.authUserId,
    this.authUser,
    required this.level,
    required this.levelLabel,
    required this.ducksInHome,
    required this.cuacksClub,
    required this.ordersMade,
  });

  factory ServerUser({
    int? id,
    required _is.UuidValue authUserId,
    _iacs.AuthUser? authUser,
    required String level,
    required String levelLabel,
    required int ducksInHome,
    required int cuacksClub,
    required int ordersMade,
  }) = _ServerUserImpl;

  factory ServerUser.fromJson(Map<String, dynamic> jsonSerialization) {
    return ServerUser(
      id: jsonSerialization['id'] as int?,
      authUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _ij3vv9tz.Protocol().deserialize<_iacs.AuthUser>(
              jsonSerialization['authUser'],
            ),
      level: jsonSerialization['level'] as String,
      levelLabel: jsonSerialization['levelLabel'] as String,
      ducksInHome: jsonSerialization['ducksInHome'] as int,
      cuacksClub: jsonSerialization['cuacksClub'] as int,
      ordersMade: jsonSerialization['ordersMade'] as int,
    );
  }

  static final t = ServerUserTable();

  static const db = ServerUserRepository._();

  @override
  int? id;

  _is.UuidValue authUserId;

  _iacs.AuthUser? authUser;

  String level;

  String levelLabel;

  int ducksInHome;

  int cuacksClub;

  int ordersMade;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ServerUser]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ServerUser copyWith({
    int? id,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser,
    String? level,
    String? levelLabel,
    int? ducksInHome,
    int? cuacksClub,
    int? ordersMade,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ServerUser',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'level': level,
      'levelLabel': levelLabel,
      'ducksInHome': ducksInHome,
      'cuacksClub': cuacksClub,
      'ordersMade': ordersMade,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ServerUser',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'level': level,
      'levelLabel': levelLabel,
      'ducksInHome': ducksInHome,
      'cuacksClub': cuacksClub,
      'ordersMade': ordersMade,
    };
  }

  static ServerUserInclude include({_iacs.AuthUserInclude? authUser}) {
    return ServerUserInclude._(authUser: authUser);
  }

  static ServerUserIncludeList includeList({
    _is.WhereExpressionBuilder<ServerUserTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ServerUserTable>? orderBy,
    _is.OrderByListBuilder<ServerUserTable>? orderByList,
    ServerUserInclude? include,
  }) {
    return ServerUserIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ServerUser.t),
      orderByList: orderByList?.call(ServerUser.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ServerUserImpl extends ServerUser {
  _ServerUserImpl({
    int? id,
    required _is.UuidValue authUserId,
    _iacs.AuthUser? authUser,
    required String level,
    required String levelLabel,
    required int ducksInHome,
    required int cuacksClub,
    required int ordersMade,
  }) : super._(
         id: id,
         authUserId: authUserId,
         authUser: authUser,
         level: level,
         levelLabel: levelLabel,
         ducksInHome: ducksInHome,
         cuacksClub: cuacksClub,
         ordersMade: ordersMade,
       );

  /// Returns a shallow copy of this [ServerUser]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ServerUser copyWith({
    Object? id = _Undefined,
    _is.UuidValue? authUserId,
    Object? authUser = _Undefined,
    String? level,
    String? levelLabel,
    int? ducksInHome,
    int? cuacksClub,
    int? ordersMade,
  }) {
    return ServerUser(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _iacs.AuthUser?
          ? authUser
          : this.authUser?.copyWith(),
      level: level ?? this.level,
      levelLabel: levelLabel ?? this.levelLabel,
      ducksInHome: ducksInHome ?? this.ducksInHome,
      cuacksClub: cuacksClub ?? this.cuacksClub,
      ordersMade: ordersMade ?? this.ordersMade,
    );
  }
}

class ServerUserUpdateTable extends _is.UpdateTable<ServerUserTable> {
  ServerUserUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> authUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<String, String> level(String value) => _is.ColumnValue(
    table.level,
    value,
  );

  _is.ColumnValue<String, String> levelLabel(String value) => _is.ColumnValue(
    table.levelLabel,
    value,
  );

  _is.ColumnValue<int, int> ducksInHome(int value) => _is.ColumnValue(
    table.ducksInHome,
    value,
  );

  _is.ColumnValue<int, int> cuacksClub(int value) => _is.ColumnValue(
    table.cuacksClub,
    value,
  );

  _is.ColumnValue<int, int> ordersMade(int value) => _is.ColumnValue(
    table.ordersMade,
    value,
  );
}

class ServerUserTable extends _is.Table<int?> {
  ServerUserTable({super.tableRelation}) : super(tableName: 'server_user') {
    updateTable = ServerUserUpdateTable(this);
    authUserId = _is.ColumnUuid(
      'authUserId',
      this,
    );
    level = _is.ColumnString(
      'level',
      this,
    );
    levelLabel = _is.ColumnString(
      'levelLabel',
      this,
    );
    ducksInHome = _is.ColumnInt(
      'ducksInHome',
      this,
    );
    cuacksClub = _is.ColumnInt(
      'cuacksClub',
      this,
    );
    ordersMade = _is.ColumnInt(
      'ordersMade',
      this,
    );
  }

  late final ServerUserUpdateTable updateTable;

  late final _is.ColumnUuid authUserId;

  _iacs.AuthUserTable? _authUser;

  late final _is.ColumnString level;

  late final _is.ColumnString levelLabel;

  late final _is.ColumnInt ducksInHome;

  late final _is.ColumnInt cuacksClub;

  late final _is.ColumnInt ordersMade;

  _iacs.AuthUserTable get authUser {
    if (_authUser != null) return _authUser!;
    _authUser = _is.createRelationTable(
      relationFieldName: 'authUser',
      field: ServerUser.t.authUserId,
      foreignField: _iacs.AuthUser.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iacs.AuthUserTable(tableRelation: foreignTableRelation),
    );
    return _authUser!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    authUserId,
    level,
    levelLabel,
    ducksInHome,
    cuacksClub,
    ordersMade,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'authUser') {
      return authUser;
    }
    return null;
  }
}

class ServerUserInclude extends _is.IncludeObject {
  ServerUserInclude._({_iacs.AuthUserInclude? authUser}) {
    _authUser = authUser;
  }

  _iacs.AuthUserInclude? _authUser;

  @override
  Map<String, _is.Include?> get includes => {'authUser': _authUser};

  @override
  _is.Table<int?> get table => ServerUser.t;
}

class ServerUserIncludeList extends _is.IncludeList {
  ServerUserIncludeList._({
    _is.WhereExpressionBuilder<ServerUserTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ServerUser.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ServerUser.t;
}

class ServerUserRepository {
  const ServerUserRepository._();

  final attachRow = const ServerUserAttachRowRepository._();

  /// Returns a list of [ServerUser]s matching the given query parameters.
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
  Future<List<ServerUser>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ServerUserTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ServerUserTable>? orderBy,
    _is.OrderByListBuilder<ServerUserTable>? orderByList,
    _is.Transaction? transaction,
    ServerUserInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ServerUser>(
      where: where?.call(ServerUser.t),
      orderBy: orderBy?.call(ServerUser.t),
      orderByList: orderByList?.call(ServerUser.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [ServerUser] matching the given query parameters.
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
  Future<ServerUser?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ServerUserTable>? where,
    int? offset,
    _is.OrderByBuilder<ServerUserTable>? orderBy,
    _is.OrderByListBuilder<ServerUserTable>? orderByList,
    _is.Transaction? transaction,
    ServerUserInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ServerUser>(
      where: where?.call(ServerUser.t),
      orderBy: orderBy?.call(ServerUser.t),
      orderByList: orderByList?.call(ServerUser.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ServerUser] by its [id] or null if no such row exists.
  Future<ServerUser?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    ServerUserInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ServerUser>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ServerUser]s in the list and returns the inserted rows.
  ///
  /// The returned [ServerUser]s will have their `id` fields set.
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
  Future<List<ServerUser>> insert(
    _is.DatabaseSession session,
    List<ServerUser> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ServerUser>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ServerUser] and returns the inserted row.
  ///
  /// The returned [ServerUser] will have its `id` field set.
  Future<ServerUser> insertRow(
    _is.DatabaseSession session,
    ServerUser row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ServerUser>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ServerUser]s in the list and returns the resulting rows.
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
  /// The returned [ServerUser]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ServerUser>> upsert(
    _is.DatabaseSession session,
    List<ServerUser> rows, {
    required _is.ColumnSelections<ServerUserTable> conflictColumns,
    _is.ColumnSelections<ServerUserTable>? updateColumns,
    _is.WhereExpressionBuilder<ServerUserTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ServerUser>(
      rows,
      conflictColumns: conflictColumns(ServerUser.t),
      updateColumns: updateColumns?.call(ServerUser.t),
      updateWhere: updateWhere?.call(ServerUser.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ServerUser] and returns the resulting row.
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
  /// The returned [ServerUser] will have its `id` field set.
  Future<ServerUser?> upsertRow(
    _is.DatabaseSession session,
    ServerUser row, {
    required _is.ColumnSelections<ServerUserTable> conflictColumns,
    _is.ColumnSelections<ServerUserTable>? updateColumns,
    _is.WhereExpressionBuilder<ServerUserTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ServerUser>(
      row,
      conflictColumns: conflictColumns(ServerUser.t),
      updateColumns: updateColumns?.call(ServerUser.t),
      updateWhere: updateWhere?.call(ServerUser.t),
      transaction: transaction,
    );
  }

  /// Updates all [ServerUser]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ServerUser>> update(
    _is.DatabaseSession session,
    List<ServerUser> rows, {
    _is.ColumnSelections<ServerUserTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ServerUser>(
      rows,
      columns: columns?.call(ServerUser.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ServerUser]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ServerUser> updateRow(
    _is.DatabaseSession session,
    ServerUser row, {
    _is.ColumnSelections<ServerUserTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ServerUser>(
      row,
      columns: columns?.call(ServerUser.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ServerUser] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ServerUser?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ServerUserUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ServerUser>(
      id,
      columnValues: columnValues(ServerUser.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ServerUser]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ServerUser>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ServerUserUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ServerUserTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ServerUserTable>? orderBy,
    _is.OrderByListBuilder<ServerUserTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ServerUser>(
      columnValues: columnValues(ServerUser.t.updateTable),
      where: where(ServerUser.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ServerUser.t),
      orderByList: orderByList?.call(ServerUser.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ServerUser]s in the list and returns the deleted rows.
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
  Future<List<ServerUser>> delete(
    _is.DatabaseSession session,
    List<ServerUser> rows, {
    _is.OrderByBuilder<ServerUserTable>? orderBy,
    _is.OrderByListBuilder<ServerUserTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ServerUser>(
      rows,
      orderBy: orderBy?.call(ServerUser.t),
      orderByList: orderByList?.call(ServerUser.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ServerUser].
  Future<ServerUser> deleteRow(
    _is.DatabaseSession session,
    ServerUser row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ServerUser>(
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
  Future<List<ServerUser>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ServerUserTable> where,
    _is.OrderByBuilder<ServerUserTable>? orderBy,
    _is.OrderByListBuilder<ServerUserTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ServerUser>(
      where: where(ServerUser.t),
      orderBy: orderBy?.call(ServerUser.t),
      orderByList: orderByList?.call(ServerUser.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ServerUserTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ServerUser>(
      where: where?.call(ServerUser.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ServerUser] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ServerUserTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ServerUser>(
      where: where(ServerUser.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class ServerUserAttachRowRepository {
  const ServerUserAttachRowRepository._();

  /// Creates a relation between the given [ServerUser] and [AuthUser]
  /// by setting the [ServerUser]'s foreign key `authUserId` to refer to the [AuthUser].
  Future<void> authUser(
    _is.DatabaseSession session,
    ServerUser serverUser,
    _iacs.AuthUser authUser, {
    _is.Transaction? transaction,
  }) async {
    if (serverUser.id == null) {
      throw ArgumentError.notNull('serverUser.id');
    }
    if (authUser.id == null) {
      throw ArgumentError.notNull('authUser.id');
    }

    var $serverUser = serverUser.copyWith(authUserId: authUser.id);
    await session.db.updateRow<ServerUser>(
      $serverUser,
      columns: [ServerUser.t.authUserId],
      transaction: transaction,
    );
  }
}
