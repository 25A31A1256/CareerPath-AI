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
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;

abstract class StudentRoadmap
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  StudentRoadmap._({
    this.id,
    required this.authUserId,
    required this.targetCareer,
    required this.completedSteps,
    required this.updatedAt,
  });

  factory StudentRoadmap({
    int? id,
    required String authUserId,
    required String targetCareer,
    required String completedSteps,
    required DateTime updatedAt,
  }) = _StudentRoadmapImpl;

  factory StudentRoadmap.fromJson(Map<String, dynamic> jsonSerialization) {
    return StudentRoadmap(
      id: jsonSerialization['id'] as int?,
      authUserId: jsonSerialization['authUserId'] as String,
      targetCareer: jsonSerialization['targetCareer'] as String,
      completedSteps: jsonSerialization['completedSteps'] as String,
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = StudentRoadmapTable();

  static const db = StudentRoadmapRepository._();

  @override
  int? id;

  String authUserId;

  String targetCareer;

  String completedSteps;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [StudentRoadmap]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  StudentRoadmap copyWith({
    int? id,
    String? authUserId,
    String? targetCareer,
    String? completedSteps,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StudentRoadmap',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'targetCareer': targetCareer,
      'completedSteps': completedSteps,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StudentRoadmap',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'targetCareer': targetCareer,
      'completedSteps': completedSteps,
      'updatedAt': updatedAt.toJson(),
    };
  }

  static StudentRoadmapInclude include() {
    return StudentRoadmapInclude._();
  }

  static StudentRoadmapIncludeList includeList({
    _is.WhereExpressionBuilder<StudentRoadmapTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StudentRoadmapTable>? orderBy,
    _is.OrderByListBuilder<StudentRoadmapTable>? orderByList,
    StudentRoadmapInclude? include,
  }) {
    return StudentRoadmapIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(StudentRoadmap.t),
      orderByList: orderByList?.call(StudentRoadmap.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StudentRoadmapImpl extends StudentRoadmap {
  _StudentRoadmapImpl({
    int? id,
    required String authUserId,
    required String targetCareer,
    required String completedSteps,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         targetCareer: targetCareer,
         completedSteps: completedSteps,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [StudentRoadmap]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  StudentRoadmap copyWith({
    Object? id = _Undefined,
    String? authUserId,
    String? targetCareer,
    String? completedSteps,
    DateTime? updatedAt,
  }) {
    return StudentRoadmap(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      targetCareer: targetCareer ?? this.targetCareer,
      completedSteps: completedSteps ?? this.completedSteps,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class StudentRoadmapUpdateTable extends _is.UpdateTable<StudentRoadmapTable> {
  StudentRoadmapUpdateTable(super.table);

  _is.ColumnValue<String, String> authUserId(String value) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<String, String> targetCareer(String value) => _is.ColumnValue(
    table.targetCareer,
    value,
  );

  _is.ColumnValue<String, String> completedSteps(String value) =>
      _is.ColumnValue(
        table.completedSteps,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class StudentRoadmapTable extends _is.Table<int?> {
  StudentRoadmapTable({super.tableRelation})
    : super(tableName: 'student_roadmap') {
    updateTable = StudentRoadmapUpdateTable(this);
    authUserId = _is.ColumnString(
      'authUserId',
      this,
    );
    targetCareer = _is.ColumnString(
      'targetCareer',
      this,
    );
    completedSteps = _is.ColumnString(
      'completedSteps',
      this,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final StudentRoadmapUpdateTable updateTable;

  late final _is.ColumnString authUserId;

  late final _is.ColumnString targetCareer;

  late final _is.ColumnString completedSteps;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    authUserId,
    targetCareer,
    completedSteps,
    updatedAt,
  ];
}

class StudentRoadmapInclude extends _is.IncludeObject {
  StudentRoadmapInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => StudentRoadmap.t;
}

class StudentRoadmapIncludeList extends _is.IncludeList {
  StudentRoadmapIncludeList._({
    _is.WhereExpressionBuilder<StudentRoadmapTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(StudentRoadmap.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => StudentRoadmap.t;
}

class StudentRoadmapRepository {
  const StudentRoadmapRepository._();

  /// Returns a list of [StudentRoadmap]s matching the given query parameters.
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
  Future<List<StudentRoadmap>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StudentRoadmapTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StudentRoadmapTable>? orderBy,
    _is.OrderByListBuilder<StudentRoadmapTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<StudentRoadmap>(
      where: where?.call(StudentRoadmap.t),
      orderBy: orderBy?.call(StudentRoadmap.t),
      orderByList: orderByList?.call(StudentRoadmap.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [StudentRoadmap]s matching the given query parameters every time the
  /// source tables are modified.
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
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `StudentRoadmap.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<StudentRoadmap>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StudentRoadmapTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StudentRoadmapTable>? orderBy,
    _is.OrderByListBuilder<StudentRoadmapTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<StudentRoadmap>(
      where: where?.call(StudentRoadmap.t),
      orderBy: orderBy?.call(StudentRoadmap.t),
      orderByList: orderByList?.call(StudentRoadmap.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [StudentRoadmap] matching the given query parameters.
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
  Future<StudentRoadmap?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StudentRoadmapTable>? where,
    int? offset,
    _is.OrderByBuilder<StudentRoadmapTable>? orderBy,
    _is.OrderByListBuilder<StudentRoadmapTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<StudentRoadmap>(
      where: where?.call(StudentRoadmap.t),
      orderBy: orderBy?.call(StudentRoadmap.t),
      orderByList: orderByList?.call(StudentRoadmap.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [StudentRoadmap] by its [id] or null if no such row exists.
  Future<StudentRoadmap?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<StudentRoadmap>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [StudentRoadmap]s in the list and returns the inserted rows.
  ///
  /// The returned [StudentRoadmap]s will have their `id` fields set.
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
  Future<List<StudentRoadmap>> insert(
    _is.DatabaseSession session,
    List<StudentRoadmap> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<StudentRoadmap>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [StudentRoadmap] and returns the inserted row.
  ///
  /// The returned [StudentRoadmap] will have its `id` field set.
  Future<StudentRoadmap> insertRow(
    _is.DatabaseSession session,
    StudentRoadmap row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<StudentRoadmap>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [StudentRoadmap]s in the list and returns the resulting rows.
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
  /// The returned [StudentRoadmap]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StudentRoadmap>> upsert(
    _is.DatabaseSession session,
    List<StudentRoadmap> rows, {
    required _is.ColumnSelections<StudentRoadmapTable> conflictColumns,
    _is.ColumnSelections<StudentRoadmapTable>? updateColumns,
    _is.WhereExpressionBuilder<StudentRoadmapTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<StudentRoadmap>(
      rows,
      conflictColumns: conflictColumns(StudentRoadmap.t),
      updateColumns: updateColumns?.call(StudentRoadmap.t),
      updateWhere: updateWhere?.call(StudentRoadmap.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [StudentRoadmap] and returns the resulting row.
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
  /// The returned [StudentRoadmap] will have its `id` field set.
  Future<StudentRoadmap?> upsertRow(
    _is.DatabaseSession session,
    StudentRoadmap row, {
    required _is.ColumnSelections<StudentRoadmapTable> conflictColumns,
    _is.ColumnSelections<StudentRoadmapTable>? updateColumns,
    _is.WhereExpressionBuilder<StudentRoadmapTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<StudentRoadmap>(
      row,
      conflictColumns: conflictColumns(StudentRoadmap.t),
      updateColumns: updateColumns?.call(StudentRoadmap.t),
      updateWhere: updateWhere?.call(StudentRoadmap.t),
      transaction: transaction,
    );
  }

  /// Updates all [StudentRoadmap]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StudentRoadmap>> update(
    _is.DatabaseSession session,
    List<StudentRoadmap> rows, {
    _is.ColumnSelections<StudentRoadmapTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<StudentRoadmap>(
      rows,
      columns: columns?.call(StudentRoadmap.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [StudentRoadmap]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<StudentRoadmap> updateRow(
    _is.DatabaseSession session,
    StudentRoadmap row, {
    _is.ColumnSelections<StudentRoadmapTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<StudentRoadmap>(
      row,
      columns: columns?.call(StudentRoadmap.t),
      transaction: transaction,
    );
  }

  /// Updates a single [StudentRoadmap] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<StudentRoadmap?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<StudentRoadmapUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<StudentRoadmap>(
      id,
      columnValues: columnValues(StudentRoadmap.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [StudentRoadmap]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StudentRoadmap>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<StudentRoadmapUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<StudentRoadmapTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StudentRoadmapTable>? orderBy,
    _is.OrderByListBuilder<StudentRoadmapTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<StudentRoadmap>(
      columnValues: columnValues(StudentRoadmap.t.updateTable),
      where: where(StudentRoadmap.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(StudentRoadmap.t),
      orderByList: orderByList?.call(StudentRoadmap.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [StudentRoadmap]s in the list and returns the deleted rows.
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
  Future<List<StudentRoadmap>> delete(
    _is.DatabaseSession session,
    List<StudentRoadmap> rows, {
    _is.OrderByBuilder<StudentRoadmapTable>? orderBy,
    _is.OrderByListBuilder<StudentRoadmapTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<StudentRoadmap>(
      rows,
      orderBy: orderBy?.call(StudentRoadmap.t),
      orderByList: orderByList?.call(StudentRoadmap.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [StudentRoadmap].
  Future<StudentRoadmap> deleteRow(
    _is.DatabaseSession session,
    StudentRoadmap row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<StudentRoadmap>(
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
  Future<List<StudentRoadmap>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<StudentRoadmapTable> where,
    _is.OrderByBuilder<StudentRoadmapTable>? orderBy,
    _is.OrderByListBuilder<StudentRoadmapTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<StudentRoadmap>(
      where: where(StudentRoadmap.t),
      orderBy: orderBy?.call(StudentRoadmap.t),
      orderByList: orderByList?.call(StudentRoadmap.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StudentRoadmapTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<StudentRoadmap>(
      where: where?.call(StudentRoadmap.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [StudentRoadmap] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<StudentRoadmapTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<StudentRoadmap>(
      where: where(StudentRoadmap.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
