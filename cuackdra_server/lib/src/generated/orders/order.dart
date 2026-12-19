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
import '../orders/order_status.dart' as _i2b33p21;
import '../profile/server_user.dart' as _i2j7teto;

abstract class Order implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Order._({
    this.id,
    required this.serverUserId,
    this.serverUser,
    required this.status,
    required this.totalCents,
    this.eta,
    required this.createdAt,
    this.receiverName,
    this.shippingAddress,
    this.shippingPostalCode,
    this.shippingCity,
    this.shippingPhone,
    this.paymentMethod,
    required this.billingSameAsShipping,
    this.billingName,
    this.billingTaxId,
    this.billingPostalCode,
    this.billingAddress,
    this.idempotencyKey,
  });

  factory Order({
    int? id,
    required int serverUserId,
    _i2j7teto.ServerUser? serverUser,
    required _i2b33p21.OrderStatus status,
    required int totalCents,
    DateTime? eta,
    required DateTime createdAt,
    String? receiverName,
    String? shippingAddress,
    String? shippingPostalCode,
    String? shippingCity,
    String? shippingPhone,
    String? paymentMethod,
    required bool billingSameAsShipping,
    String? billingName,
    String? billingTaxId,
    String? billingPostalCode,
    String? billingAddress,
    String? idempotencyKey,
  }) = _OrderImpl;

  factory Order.fromJson(Map<String, dynamic> jsonSerialization) {
    return Order(
      id: jsonSerialization['id'] as int?,
      serverUserId: jsonSerialization['serverUserId'] as int,
      serverUser: jsonSerialization['serverUser'] == null
          ? null
          : _ij3vv9tz.Protocol().deserialize<_i2j7teto.ServerUser>(
              jsonSerialization['serverUser'],
            ),
      status: _i2b33p21.OrderStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      totalCents: jsonSerialization['totalCents'] as int,
      eta: jsonSerialization['eta'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['eta']),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      receiverName: jsonSerialization['receiverName'] as String?,
      shippingAddress: jsonSerialization['shippingAddress'] as String?,
      shippingPostalCode: jsonSerialization['shippingPostalCode'] as String?,
      shippingCity: jsonSerialization['shippingCity'] as String?,
      shippingPhone: jsonSerialization['shippingPhone'] as String?,
      paymentMethod: jsonSerialization['paymentMethod'] as String?,
      billingSameAsShipping: _is.BoolJsonExtension.fromJson(
        jsonSerialization['billingSameAsShipping'],
      ),
      billingName: jsonSerialization['billingName'] as String?,
      billingTaxId: jsonSerialization['billingTaxId'] as String?,
      billingPostalCode: jsonSerialization['billingPostalCode'] as String?,
      billingAddress: jsonSerialization['billingAddress'] as String?,
      idempotencyKey: jsonSerialization['idempotencyKey'] as String?,
    );
  }

  static final t = OrderTable();

  static const db = OrderRepository._();

  @override
  int? id;

  int serverUserId;

  _i2j7teto.ServerUser? serverUser;

  _i2b33p21.OrderStatus status;

  int totalCents;

  DateTime? eta;

  DateTime createdAt;

  String? receiverName;

  String? shippingAddress;

  String? shippingPostalCode;

  String? shippingCity;

  String? shippingPhone;

  String? paymentMethod;

  bool billingSameAsShipping;

  String? billingName;

  String? billingTaxId;

  String? billingPostalCode;

  String? billingAddress;

  String? idempotencyKey;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Order]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Order copyWith({
    int? id,
    int? serverUserId,
    _i2j7teto.ServerUser? serverUser,
    _i2b33p21.OrderStatus? status,
    int? totalCents,
    DateTime? eta,
    DateTime? createdAt,
    String? receiverName,
    String? shippingAddress,
    String? shippingPostalCode,
    String? shippingCity,
    String? shippingPhone,
    String? paymentMethod,
    bool? billingSameAsShipping,
    String? billingName,
    String? billingTaxId,
    String? billingPostalCode,
    String? billingAddress,
    String? idempotencyKey,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Order',
      if (id != null) 'id': id,
      'serverUserId': serverUserId,
      if (serverUser != null) 'serverUser': serverUser?.toJson(),
      'status': status.toJson(),
      'totalCents': totalCents,
      if (eta != null) 'eta': eta?.toJson(),
      'createdAt': createdAt.toJson(),
      if (receiverName != null) 'receiverName': receiverName,
      if (shippingAddress != null) 'shippingAddress': shippingAddress,
      if (shippingPostalCode != null) 'shippingPostalCode': shippingPostalCode,
      if (shippingCity != null) 'shippingCity': shippingCity,
      if (shippingPhone != null) 'shippingPhone': shippingPhone,
      if (paymentMethod != null) 'paymentMethod': paymentMethod,
      'billingSameAsShipping': billingSameAsShipping,
      if (billingName != null) 'billingName': billingName,
      if (billingTaxId != null) 'billingTaxId': billingTaxId,
      if (billingPostalCode != null) 'billingPostalCode': billingPostalCode,
      if (billingAddress != null) 'billingAddress': billingAddress,
      if (idempotencyKey != null) 'idempotencyKey': idempotencyKey,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Order',
      if (id != null) 'id': id,
      'serverUserId': serverUserId,
      if (serverUser != null) 'serverUser': serverUser?.toJsonForProtocol(),
      'status': status.toJson(),
      'totalCents': totalCents,
      if (eta != null) 'eta': eta?.toJson(),
      'createdAt': createdAt.toJson(),
      if (receiverName != null) 'receiverName': receiverName,
      if (shippingAddress != null) 'shippingAddress': shippingAddress,
      if (shippingPostalCode != null) 'shippingPostalCode': shippingPostalCode,
      if (shippingCity != null) 'shippingCity': shippingCity,
      if (shippingPhone != null) 'shippingPhone': shippingPhone,
      if (paymentMethod != null) 'paymentMethod': paymentMethod,
      'billingSameAsShipping': billingSameAsShipping,
      if (billingName != null) 'billingName': billingName,
      if (billingTaxId != null) 'billingTaxId': billingTaxId,
      if (billingPostalCode != null) 'billingPostalCode': billingPostalCode,
      if (billingAddress != null) 'billingAddress': billingAddress,
      if (idempotencyKey != null) 'idempotencyKey': idempotencyKey,
    };
  }

  static OrderInclude include({_i2j7teto.ServerUserInclude? serverUser}) {
    return OrderInclude._(serverUser: serverUser);
  }

  static OrderIncludeList includeList({
    _is.WhereExpressionBuilder<OrderTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OrderTable>? orderBy,
    _is.OrderByListBuilder<OrderTable>? orderByList,
    OrderInclude? include,
  }) {
    return OrderIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Order.t),
      orderByList: orderByList?.call(Order.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _OrderImpl extends Order {
  _OrderImpl({
    int? id,
    required int serverUserId,
    _i2j7teto.ServerUser? serverUser,
    required _i2b33p21.OrderStatus status,
    required int totalCents,
    DateTime? eta,
    required DateTime createdAt,
    String? receiverName,
    String? shippingAddress,
    String? shippingPostalCode,
    String? shippingCity,
    String? shippingPhone,
    String? paymentMethod,
    required bool billingSameAsShipping,
    String? billingName,
    String? billingTaxId,
    String? billingPostalCode,
    String? billingAddress,
    String? idempotencyKey,
  }) : super._(
         id: id,
         serverUserId: serverUserId,
         serverUser: serverUser,
         status: status,
         totalCents: totalCents,
         eta: eta,
         createdAt: createdAt,
         receiverName: receiverName,
         shippingAddress: shippingAddress,
         shippingPostalCode: shippingPostalCode,
         shippingCity: shippingCity,
         shippingPhone: shippingPhone,
         paymentMethod: paymentMethod,
         billingSameAsShipping: billingSameAsShipping,
         billingName: billingName,
         billingTaxId: billingTaxId,
         billingPostalCode: billingPostalCode,
         billingAddress: billingAddress,
         idempotencyKey: idempotencyKey,
       );

  /// Returns a shallow copy of this [Order]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Order copyWith({
    Object? id = _Undefined,
    int? serverUserId,
    Object? serverUser = _Undefined,
    _i2b33p21.OrderStatus? status,
    int? totalCents,
    Object? eta = _Undefined,
    DateTime? createdAt,
    Object? receiverName = _Undefined,
    Object? shippingAddress = _Undefined,
    Object? shippingPostalCode = _Undefined,
    Object? shippingCity = _Undefined,
    Object? shippingPhone = _Undefined,
    Object? paymentMethod = _Undefined,
    bool? billingSameAsShipping,
    Object? billingName = _Undefined,
    Object? billingTaxId = _Undefined,
    Object? billingPostalCode = _Undefined,
    Object? billingAddress = _Undefined,
    Object? idempotencyKey = _Undefined,
  }) {
    return Order(
      id: id is int? ? id : this.id,
      serverUserId: serverUserId ?? this.serverUserId,
      serverUser: serverUser is _i2j7teto.ServerUser?
          ? serverUser
          : this.serverUser?.copyWith(),
      status: status ?? this.status,
      totalCents: totalCents ?? this.totalCents,
      eta: eta is DateTime? ? eta : this.eta,
      createdAt: createdAt ?? this.createdAt,
      receiverName: receiverName is String? ? receiverName : this.receiverName,
      shippingAddress: shippingAddress is String?
          ? shippingAddress
          : this.shippingAddress,
      shippingPostalCode: shippingPostalCode is String?
          ? shippingPostalCode
          : this.shippingPostalCode,
      shippingCity: shippingCity is String? ? shippingCity : this.shippingCity,
      shippingPhone: shippingPhone is String?
          ? shippingPhone
          : this.shippingPhone,
      paymentMethod: paymentMethod is String?
          ? paymentMethod
          : this.paymentMethod,
      billingSameAsShipping:
          billingSameAsShipping ?? this.billingSameAsShipping,
      billingName: billingName is String? ? billingName : this.billingName,
      billingTaxId: billingTaxId is String? ? billingTaxId : this.billingTaxId,
      billingPostalCode: billingPostalCode is String?
          ? billingPostalCode
          : this.billingPostalCode,
      billingAddress: billingAddress is String?
          ? billingAddress
          : this.billingAddress,
      idempotencyKey: idempotencyKey is String?
          ? idempotencyKey
          : this.idempotencyKey,
    );
  }
}

class OrderUpdateTable extends _is.UpdateTable<OrderTable> {
  OrderUpdateTable(super.table);

  _is.ColumnValue<int, int> serverUserId(int value) => _is.ColumnValue(
    table.serverUserId,
    value,
  );

  _is.ColumnValue<_i2b33p21.OrderStatus, _i2b33p21.OrderStatus> status(
    _i2b33p21.OrderStatus value,
  ) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<int, int> totalCents(int value) => _is.ColumnValue(
    table.totalCents,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> eta(DateTime? value) => _is.ColumnValue(
    table.eta,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<String, String> receiverName(String? value) =>
      _is.ColumnValue(
        table.receiverName,
        value,
      );

  _is.ColumnValue<String, String> shippingAddress(String? value) =>
      _is.ColumnValue(
        table.shippingAddress,
        value,
      );

  _is.ColumnValue<String, String> shippingPostalCode(String? value) =>
      _is.ColumnValue(
        table.shippingPostalCode,
        value,
      );

  _is.ColumnValue<String, String> shippingCity(String? value) =>
      _is.ColumnValue(
        table.shippingCity,
        value,
      );

  _is.ColumnValue<String, String> shippingPhone(String? value) =>
      _is.ColumnValue(
        table.shippingPhone,
        value,
      );

  _is.ColumnValue<String, String> paymentMethod(String? value) =>
      _is.ColumnValue(
        table.paymentMethod,
        value,
      );

  _is.ColumnValue<bool, bool> billingSameAsShipping(bool value) =>
      _is.ColumnValue(
        table.billingSameAsShipping,
        value,
      );

  _is.ColumnValue<String, String> billingName(String? value) => _is.ColumnValue(
    table.billingName,
    value,
  );

  _is.ColumnValue<String, String> billingTaxId(String? value) =>
      _is.ColumnValue(
        table.billingTaxId,
        value,
      );

  _is.ColumnValue<String, String> billingPostalCode(String? value) =>
      _is.ColumnValue(
        table.billingPostalCode,
        value,
      );

  _is.ColumnValue<String, String> billingAddress(String? value) =>
      _is.ColumnValue(
        table.billingAddress,
        value,
      );

  _is.ColumnValue<String, String> idempotencyKey(String? value) =>
      _is.ColumnValue(
        table.idempotencyKey,
        value,
      );
}

class OrderTable extends _is.Table<int?> {
  OrderTable({super.tableRelation}) : super(tableName: 'order') {
    updateTable = OrderUpdateTable(this);
    serverUserId = _is.ColumnInt(
      'serverUserId',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
    );
    totalCents = _is.ColumnInt(
      'totalCents',
      this,
    );
    eta = _is.ColumnDateTime(
      'eta',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
    receiverName = _is.ColumnString(
      'receiverName',
      this,
    );
    shippingAddress = _is.ColumnString(
      'shippingAddress',
      this,
    );
    shippingPostalCode = _is.ColumnString(
      'shippingPostalCode',
      this,
    );
    shippingCity = _is.ColumnString(
      'shippingCity',
      this,
    );
    shippingPhone = _is.ColumnString(
      'shippingPhone',
      this,
    );
    paymentMethod = _is.ColumnString(
      'paymentMethod',
      this,
    );
    billingSameAsShipping = _is.ColumnBool(
      'billingSameAsShipping',
      this,
    );
    billingName = _is.ColumnString(
      'billingName',
      this,
    );
    billingTaxId = _is.ColumnString(
      'billingTaxId',
      this,
    );
    billingPostalCode = _is.ColumnString(
      'billingPostalCode',
      this,
    );
    billingAddress = _is.ColumnString(
      'billingAddress',
      this,
    );
    idempotencyKey = _is.ColumnString(
      'idempotencyKey',
      this,
    );
  }

  late final OrderUpdateTable updateTable;

  late final _is.ColumnInt serverUserId;

  _i2j7teto.ServerUserTable? _serverUser;

  late final _is.ColumnEnum<_i2b33p21.OrderStatus> status;

  late final _is.ColumnInt totalCents;

  late final _is.ColumnDateTime eta;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnString receiverName;

  late final _is.ColumnString shippingAddress;

  late final _is.ColumnString shippingPostalCode;

  late final _is.ColumnString shippingCity;

  late final _is.ColumnString shippingPhone;

  late final _is.ColumnString paymentMethod;

  late final _is.ColumnBool billingSameAsShipping;

  late final _is.ColumnString billingName;

  late final _is.ColumnString billingTaxId;

  late final _is.ColumnString billingPostalCode;

  late final _is.ColumnString billingAddress;

  late final _is.ColumnString idempotencyKey;

  _i2j7teto.ServerUserTable get serverUser {
    if (_serverUser != null) return _serverUser!;
    _serverUser = _is.createRelationTable(
      relationFieldName: 'serverUser',
      field: Order.t.serverUserId,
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
    status,
    totalCents,
    eta,
    createdAt,
    receiverName,
    shippingAddress,
    shippingPostalCode,
    shippingCity,
    shippingPhone,
    paymentMethod,
    billingSameAsShipping,
    billingName,
    billingTaxId,
    billingPostalCode,
    billingAddress,
    idempotencyKey,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'serverUser') {
      return serverUser;
    }
    return null;
  }
}

class OrderInclude extends _is.IncludeObject {
  OrderInclude._({_i2j7teto.ServerUserInclude? serverUser}) {
    _serverUser = serverUser;
  }

  _i2j7teto.ServerUserInclude? _serverUser;

  @override
  Map<String, _is.Include?> get includes => {'serverUser': _serverUser};

  @override
  _is.Table<int?> get table => Order.t;
}

class OrderIncludeList extends _is.IncludeList {
  OrderIncludeList._({
    _is.WhereExpressionBuilder<OrderTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Order.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Order.t;
}

class OrderRepository {
  const OrderRepository._();

  final attachRow = const OrderAttachRowRepository._();

  /// Returns a list of [Order]s matching the given query parameters.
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
  Future<List<Order>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OrderTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OrderTable>? orderBy,
    _is.OrderByListBuilder<OrderTable>? orderByList,
    _is.Transaction? transaction,
    OrderInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Order>(
      where: where?.call(Order.t),
      orderBy: orderBy?.call(Order.t),
      orderByList: orderByList?.call(Order.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [Order] matching the given query parameters.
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
  Future<Order?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OrderTable>? where,
    int? offset,
    _is.OrderByBuilder<OrderTable>? orderBy,
    _is.OrderByListBuilder<OrderTable>? orderByList,
    _is.Transaction? transaction,
    OrderInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Order>(
      where: where?.call(Order.t),
      orderBy: orderBy?.call(Order.t),
      orderByList: orderByList?.call(Order.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Order] by its [id] or null if no such row exists.
  Future<Order?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    OrderInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Order>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Order]s in the list and returns the inserted rows.
  ///
  /// The returned [Order]s will have their `id` fields set.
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
  Future<List<Order>> insert(
    _is.DatabaseSession session,
    List<Order> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Order>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Order] and returns the inserted row.
  ///
  /// The returned [Order] will have its `id` field set.
  Future<Order> insertRow(
    _is.DatabaseSession session,
    Order row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Order>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Order]s in the list and returns the resulting rows.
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
  /// The returned [Order]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Order>> upsert(
    _is.DatabaseSession session,
    List<Order> rows, {
    required _is.ColumnSelections<OrderTable> conflictColumns,
    _is.ColumnSelections<OrderTable>? updateColumns,
    _is.WhereExpressionBuilder<OrderTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Order>(
      rows,
      conflictColumns: conflictColumns(Order.t),
      updateColumns: updateColumns?.call(Order.t),
      updateWhere: updateWhere?.call(Order.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Order] and returns the resulting row.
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
  /// The returned [Order] will have its `id` field set.
  Future<Order?> upsertRow(
    _is.DatabaseSession session,
    Order row, {
    required _is.ColumnSelections<OrderTable> conflictColumns,
    _is.ColumnSelections<OrderTable>? updateColumns,
    _is.WhereExpressionBuilder<OrderTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Order>(
      row,
      conflictColumns: conflictColumns(Order.t),
      updateColumns: updateColumns?.call(Order.t),
      updateWhere: updateWhere?.call(Order.t),
      transaction: transaction,
    );
  }

  /// Updates all [Order]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Order>> update(
    _is.DatabaseSession session,
    List<Order> rows, {
    _is.ColumnSelections<OrderTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Order>(
      rows,
      columns: columns?.call(Order.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Order]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Order> updateRow(
    _is.DatabaseSession session,
    Order row, {
    _is.ColumnSelections<OrderTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Order>(
      row,
      columns: columns?.call(Order.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Order] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Order?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<OrderUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Order>(
      id,
      columnValues: columnValues(Order.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Order]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Order>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<OrderUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<OrderTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OrderTable>? orderBy,
    _is.OrderByListBuilder<OrderTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Order>(
      columnValues: columnValues(Order.t.updateTable),
      where: where(Order.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Order.t),
      orderByList: orderByList?.call(Order.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Order]s in the list and returns the deleted rows.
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
  Future<List<Order>> delete(
    _is.DatabaseSession session,
    List<Order> rows, {
    _is.OrderByBuilder<OrderTable>? orderBy,
    _is.OrderByListBuilder<OrderTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Order>(
      rows,
      orderBy: orderBy?.call(Order.t),
      orderByList: orderByList?.call(Order.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Order].
  Future<Order> deleteRow(
    _is.DatabaseSession session,
    Order row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Order>(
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
  Future<List<Order>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<OrderTable> where,
    _is.OrderByBuilder<OrderTable>? orderBy,
    _is.OrderByListBuilder<OrderTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Order>(
      where: where(Order.t),
      orderBy: orderBy?.call(Order.t),
      orderByList: orderByList?.call(Order.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OrderTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Order>(
      where: where?.call(Order.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Order] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<OrderTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Order>(
      where: where(Order.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class OrderAttachRowRepository {
  const OrderAttachRowRepository._();

  /// Creates a relation between the given [Order] and [ServerUser]
  /// by setting the [Order]'s foreign key `serverUserId` to refer to the [ServerUser].
  Future<void> serverUser(
    _is.DatabaseSession session,
    Order order,
    _i2j7teto.ServerUser serverUser, {
    _is.Transaction? transaction,
  }) async {
    if (order.id == null) {
      throw ArgumentError.notNull('order.id');
    }
    if (serverUser.id == null) {
      throw ArgumentError.notNull('serverUser.id');
    }

    var $order = order.copyWith(serverUserId: serverUser.id);
    await session.db.updateRow<Order>(
      $order,
      columns: [Order.t.serverUserId],
      transaction: transaction,
    );
  }
}
