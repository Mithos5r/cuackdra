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

abstract class NewsArticle
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  NewsArticle._({
    this.id,
    required this.title,
    required this.excerpt,
    required this.category,
    required this.imageUrl,
    required this.date,
    bool? published,
    this.position,
  }) : published = published ?? true;

  factory NewsArticle({
    int? id,
    required String title,
    required String excerpt,
    required String category,
    required String imageUrl,
    required DateTime date,
    bool? published,
    int? position,
  }) = _NewsArticleImpl;

  factory NewsArticle.fromJson(Map<String, dynamic> jsonSerialization) {
    return NewsArticle(
      id: jsonSerialization['id'] as int?,
      title: jsonSerialization['title'] as String,
      excerpt: jsonSerialization['excerpt'] as String,
      category: jsonSerialization['category'] as String,
      imageUrl: jsonSerialization['imageUrl'] as String,
      date: _is.DateTimeJsonExtension.fromJson(jsonSerialization['date']),
      published: jsonSerialization['published'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['published']),
      position: jsonSerialization['position'] as int?,
    );
  }

  static final t = NewsArticleTable();

  static const db = NewsArticleRepository._();

  @override
  int? id;

  String title;

  String excerpt;

  String category;

  String imageUrl;

  DateTime date;

  bool published;

  int? position;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [NewsArticle]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  NewsArticle copyWith({
    int? id,
    String? title,
    String? excerpt,
    String? category,
    String? imageUrl,
    DateTime? date,
    bool? published,
    int? position,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'NewsArticle',
      if (id != null) 'id': id,
      'title': title,
      'excerpt': excerpt,
      'category': category,
      'imageUrl': imageUrl,
      'date': date.toJson(),
      'published': published,
      if (position != null) 'position': position,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'NewsArticle',
      if (id != null) 'id': id,
      'title': title,
      'excerpt': excerpt,
      'category': category,
      'imageUrl': imageUrl,
      'date': date.toJson(),
      'published': published,
      if (position != null) 'position': position,
    };
  }

  static NewsArticleInclude include() {
    return NewsArticleInclude._();
  }

  static NewsArticleIncludeList includeList({
    _is.WhereExpressionBuilder<NewsArticleTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NewsArticleTable>? orderBy,
    _is.OrderByListBuilder<NewsArticleTable>? orderByList,
    NewsArticleInclude? include,
  }) {
    return NewsArticleIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(NewsArticle.t),
      orderByList: orderByList?.call(NewsArticle.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _NewsArticleImpl extends NewsArticle {
  _NewsArticleImpl({
    int? id,
    required String title,
    required String excerpt,
    required String category,
    required String imageUrl,
    required DateTime date,
    bool? published,
    int? position,
  }) : super._(
         id: id,
         title: title,
         excerpt: excerpt,
         category: category,
         imageUrl: imageUrl,
         date: date,
         published: published,
         position: position,
       );

  /// Returns a shallow copy of this [NewsArticle]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  NewsArticle copyWith({
    Object? id = _Undefined,
    String? title,
    String? excerpt,
    String? category,
    String? imageUrl,
    DateTime? date,
    bool? published,
    Object? position = _Undefined,
  }) {
    return NewsArticle(
      id: id is int? ? id : this.id,
      title: title ?? this.title,
      excerpt: excerpt ?? this.excerpt,
      category: category ?? this.category,
      imageUrl: imageUrl ?? this.imageUrl,
      date: date ?? this.date,
      published: published ?? this.published,
      position: position is int? ? position : this.position,
    );
  }
}

class NewsArticleUpdateTable extends _is.UpdateTable<NewsArticleTable> {
  NewsArticleUpdateTable(super.table);

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> excerpt(String value) => _is.ColumnValue(
    table.excerpt,
    value,
  );

  _is.ColumnValue<String, String> category(String value) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<String, String> imageUrl(String value) => _is.ColumnValue(
    table.imageUrl,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> date(DateTime value) => _is.ColumnValue(
    table.date,
    value,
  );

  _is.ColumnValue<bool, bool> published(bool value) => _is.ColumnValue(
    table.published,
    value,
  );

  _is.ColumnValue<int, int> position(int? value) => _is.ColumnValue(
    table.position,
    value,
  );
}

class NewsArticleTable extends _is.Table<int?> {
  NewsArticleTable({super.tableRelation}) : super(tableName: 'news_article') {
    updateTable = NewsArticleUpdateTable(this);
    title = _is.ColumnString(
      'title',
      this,
    );
    excerpt = _is.ColumnString(
      'excerpt',
      this,
    );
    category = _is.ColumnString(
      'category',
      this,
    );
    imageUrl = _is.ColumnString(
      'imageUrl',
      this,
    );
    date = _is.ColumnDateTime(
      'date',
      this,
    );
    published = _is.ColumnBool(
      'published',
      this,
      hasDefault: true,
    );
    position = _is.ColumnInt(
      'position',
      this,
    );
  }

  late final NewsArticleUpdateTable updateTable;

  late final _is.ColumnString title;

  late final _is.ColumnString excerpt;

  late final _is.ColumnString category;

  late final _is.ColumnString imageUrl;

  late final _is.ColumnDateTime date;

  late final _is.ColumnBool published;

  late final _is.ColumnInt position;

  @override
  List<_is.Column> get columns => [
    id,
    title,
    excerpt,
    category,
    imageUrl,
    date,
    published,
    position,
  ];
}

class NewsArticleInclude extends _is.IncludeObject {
  NewsArticleInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => NewsArticle.t;
}

class NewsArticleIncludeList extends _is.IncludeList {
  NewsArticleIncludeList._({
    _is.WhereExpressionBuilder<NewsArticleTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(NewsArticle.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => NewsArticle.t;
}

class NewsArticleRepository {
  const NewsArticleRepository._();

  /// Returns a list of [NewsArticle]s matching the given query parameters.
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
  Future<List<NewsArticle>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NewsArticleTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NewsArticleTable>? orderBy,
    _is.OrderByListBuilder<NewsArticleTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<NewsArticle>(
      where: where?.call(NewsArticle.t),
      orderBy: orderBy?.call(NewsArticle.t),
      orderByList: orderByList?.call(NewsArticle.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [NewsArticle] matching the given query parameters.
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
  Future<NewsArticle?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NewsArticleTable>? where,
    int? offset,
    _is.OrderByBuilder<NewsArticleTable>? orderBy,
    _is.OrderByListBuilder<NewsArticleTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<NewsArticle>(
      where: where?.call(NewsArticle.t),
      orderBy: orderBy?.call(NewsArticle.t),
      orderByList: orderByList?.call(NewsArticle.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [NewsArticle] by its [id] or null if no such row exists.
  Future<NewsArticle?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<NewsArticle>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [NewsArticle]s in the list and returns the inserted rows.
  ///
  /// The returned [NewsArticle]s will have their `id` fields set.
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
  Future<List<NewsArticle>> insert(
    _is.DatabaseSession session,
    List<NewsArticle> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<NewsArticle>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [NewsArticle] and returns the inserted row.
  ///
  /// The returned [NewsArticle] will have its `id` field set.
  Future<NewsArticle> insertRow(
    _is.DatabaseSession session,
    NewsArticle row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<NewsArticle>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [NewsArticle]s in the list and returns the resulting rows.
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
  /// The returned [NewsArticle]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<NewsArticle>> upsert(
    _is.DatabaseSession session,
    List<NewsArticle> rows, {
    required _is.ColumnSelections<NewsArticleTable> conflictColumns,
    _is.ColumnSelections<NewsArticleTable>? updateColumns,
    _is.WhereExpressionBuilder<NewsArticleTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<NewsArticle>(
      rows,
      conflictColumns: conflictColumns(NewsArticle.t),
      updateColumns: updateColumns?.call(NewsArticle.t),
      updateWhere: updateWhere?.call(NewsArticle.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [NewsArticle] and returns the resulting row.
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
  /// The returned [NewsArticle] will have its `id` field set.
  Future<NewsArticle?> upsertRow(
    _is.DatabaseSession session,
    NewsArticle row, {
    required _is.ColumnSelections<NewsArticleTable> conflictColumns,
    _is.ColumnSelections<NewsArticleTable>? updateColumns,
    _is.WhereExpressionBuilder<NewsArticleTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<NewsArticle>(
      row,
      conflictColumns: conflictColumns(NewsArticle.t),
      updateColumns: updateColumns?.call(NewsArticle.t),
      updateWhere: updateWhere?.call(NewsArticle.t),
      transaction: transaction,
    );
  }

  /// Updates all [NewsArticle]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<NewsArticle>> update(
    _is.DatabaseSession session,
    List<NewsArticle> rows, {
    _is.ColumnSelections<NewsArticleTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<NewsArticle>(
      rows,
      columns: columns?.call(NewsArticle.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [NewsArticle]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<NewsArticle> updateRow(
    _is.DatabaseSession session,
    NewsArticle row, {
    _is.ColumnSelections<NewsArticleTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<NewsArticle>(
      row,
      columns: columns?.call(NewsArticle.t),
      transaction: transaction,
    );
  }

  /// Updates a single [NewsArticle] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<NewsArticle?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<NewsArticleUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<NewsArticle>(
      id,
      columnValues: columnValues(NewsArticle.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [NewsArticle]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<NewsArticle>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<NewsArticleUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<NewsArticleTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NewsArticleTable>? orderBy,
    _is.OrderByListBuilder<NewsArticleTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<NewsArticle>(
      columnValues: columnValues(NewsArticle.t.updateTable),
      where: where(NewsArticle.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(NewsArticle.t),
      orderByList: orderByList?.call(NewsArticle.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [NewsArticle]s in the list and returns the deleted rows.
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
  Future<List<NewsArticle>> delete(
    _is.DatabaseSession session,
    List<NewsArticle> rows, {
    _is.OrderByBuilder<NewsArticleTable>? orderBy,
    _is.OrderByListBuilder<NewsArticleTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<NewsArticle>(
      rows,
      orderBy: orderBy?.call(NewsArticle.t),
      orderByList: orderByList?.call(NewsArticle.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [NewsArticle].
  Future<NewsArticle> deleteRow(
    _is.DatabaseSession session,
    NewsArticle row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<NewsArticle>(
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
  Future<List<NewsArticle>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<NewsArticleTable> where,
    _is.OrderByBuilder<NewsArticleTable>? orderBy,
    _is.OrderByListBuilder<NewsArticleTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<NewsArticle>(
      where: where(NewsArticle.t),
      orderBy: orderBy?.call(NewsArticle.t),
      orderByList: orderByList?.call(NewsArticle.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NewsArticleTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<NewsArticle>(
      where: where?.call(NewsArticle.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [NewsArticle] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<NewsArticleTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<NewsArticle>(
      where: where(NewsArticle.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
