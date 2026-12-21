// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $PendingAttendanceRowsTable extends PendingAttendanceRows
    with TableInfo<$PendingAttendanceRowsTable, PendingAttendanceRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PendingAttendanceRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemsJsonMeta = const VerificationMeta(
    'itemsJson',
  );
  @override
  late final GeneratedColumn<String> itemsJson = GeneratedColumn<String>(
    'items_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _queuedAtMeta = const VerificationMeta(
    'queuedAt',
  );
  @override
  late final GeneratedColumn<DateTime> queuedAt = GeneratedColumn<DateTime>(
    'queued_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [sessionId, itemsJson, queuedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pending_attendance_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<PendingAttendanceRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('items_json')) {
      context.handle(
        _itemsJsonMeta,
        itemsJson.isAcceptableOrUnknown(data['items_json']!, _itemsJsonMeta),
      );
    } else if (isInserting) {
      context.missing(_itemsJsonMeta);
    }
    if (data.containsKey('queued_at')) {
      context.handle(
        _queuedAtMeta,
        queuedAt.isAcceptableOrUnknown(data['queued_at']!, _queuedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_queuedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {sessionId};
  @override
  PendingAttendanceRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PendingAttendanceRow(
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_id'],
      )!,
      itemsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}items_json'],
      )!,
      queuedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}queued_at'],
      )!,
    );
  }

  @override
  $PendingAttendanceRowsTable createAlias(String alias) {
    return $PendingAttendanceRowsTable(attachedDatabase, alias);
  }
}

class PendingAttendanceRow extends DataClass
    implements Insertable<PendingAttendanceRow> {
  final String sessionId;

  /// `AttendanceUpsertItem`s as a JSON array.
  final String itemsJson;
  final DateTime queuedAt;
  const PendingAttendanceRow({
    required this.sessionId,
    required this.itemsJson,
    required this.queuedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['session_id'] = Variable<String>(sessionId);
    map['items_json'] = Variable<String>(itemsJson);
    map['queued_at'] = Variable<DateTime>(queuedAt);
    return map;
  }

  PendingAttendanceRowsCompanion toCompanion(bool nullToAbsent) {
    return PendingAttendanceRowsCompanion(
      sessionId: Value(sessionId),
      itemsJson: Value(itemsJson),
      queuedAt: Value(queuedAt),
    );
  }

  factory PendingAttendanceRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PendingAttendanceRow(
      sessionId: serializer.fromJson<String>(json['sessionId']),
      itemsJson: serializer.fromJson<String>(json['itemsJson']),
      queuedAt: serializer.fromJson<DateTime>(json['queuedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'sessionId': serializer.toJson<String>(sessionId),
      'itemsJson': serializer.toJson<String>(itemsJson),
      'queuedAt': serializer.toJson<DateTime>(queuedAt),
    };
  }

  PendingAttendanceRow copyWith({
    String? sessionId,
    String? itemsJson,
    DateTime? queuedAt,
  }) => PendingAttendanceRow(
    sessionId: sessionId ?? this.sessionId,
    itemsJson: itemsJson ?? this.itemsJson,
    queuedAt: queuedAt ?? this.queuedAt,
  );
  PendingAttendanceRow copyWithCompanion(PendingAttendanceRowsCompanion data) {
    return PendingAttendanceRow(
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      itemsJson: data.itemsJson.present ? data.itemsJson.value : this.itemsJson,
      queuedAt: data.queuedAt.present ? data.queuedAt.value : this.queuedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PendingAttendanceRow(')
          ..write('sessionId: $sessionId, ')
          ..write('itemsJson: $itemsJson, ')
          ..write('queuedAt: $queuedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(sessionId, itemsJson, queuedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PendingAttendanceRow &&
          other.sessionId == this.sessionId &&
          other.itemsJson == this.itemsJson &&
          other.queuedAt == this.queuedAt);
}

class PendingAttendanceRowsCompanion
    extends UpdateCompanion<PendingAttendanceRow> {
  final Value<String> sessionId;
  final Value<String> itemsJson;
  final Value<DateTime> queuedAt;
  final Value<int> rowid;
  const PendingAttendanceRowsCompanion({
    this.sessionId = const Value.absent(),
    this.itemsJson = const Value.absent(),
    this.queuedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PendingAttendanceRowsCompanion.insert({
    required String sessionId,
    required String itemsJson,
    required DateTime queuedAt,
    this.rowid = const Value.absent(),
  }) : sessionId = Value(sessionId),
       itemsJson = Value(itemsJson),
       queuedAt = Value(queuedAt);
  static Insertable<PendingAttendanceRow> custom({
    Expression<String>? sessionId,
    Expression<String>? itemsJson,
    Expression<DateTime>? queuedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (sessionId != null) 'session_id': sessionId,
      if (itemsJson != null) 'items_json': itemsJson,
      if (queuedAt != null) 'queued_at': queuedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PendingAttendanceRowsCompanion copyWith({
    Value<String>? sessionId,
    Value<String>? itemsJson,
    Value<DateTime>? queuedAt,
    Value<int>? rowid,
  }) {
    return PendingAttendanceRowsCompanion(
      sessionId: sessionId ?? this.sessionId,
      itemsJson: itemsJson ?? this.itemsJson,
      queuedAt: queuedAt ?? this.queuedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (itemsJson.present) {
      map['items_json'] = Variable<String>(itemsJson.value);
    }
    if (queuedAt.present) {
      map['queued_at'] = Variable<DateTime>(queuedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PendingAttendanceRowsCompanion(')
          ..write('sessionId: $sessionId, ')
          ..write('itemsJson: $itemsJson, ')
          ..write('queuedAt: $queuedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $PendingAttendanceRowsTable pendingAttendanceRows =
      $PendingAttendanceRowsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [pendingAttendanceRows];
}

typedef $$PendingAttendanceRowsTableCreateCompanionBuilder =
    PendingAttendanceRowsCompanion Function({
      required String sessionId,
      required String itemsJson,
      required DateTime queuedAt,
      Value<int> rowid,
    });
typedef $$PendingAttendanceRowsTableUpdateCompanionBuilder =
    PendingAttendanceRowsCompanion Function({
      Value<String> sessionId,
      Value<String> itemsJson,
      Value<DateTime> queuedAt,
      Value<int> rowid,
    });

class $$PendingAttendanceRowsTableFilterComposer
    extends Composer<_$AppDatabase, $PendingAttendanceRowsTable> {
  $$PendingAttendanceRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemsJson => $composableBuilder(
    column: $table.itemsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get queuedAt => $composableBuilder(
    column: $table.queuedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PendingAttendanceRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $PendingAttendanceRowsTable> {
  $$PendingAttendanceRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemsJson => $composableBuilder(
    column: $table.itemsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get queuedAt => $composableBuilder(
    column: $table.queuedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PendingAttendanceRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PendingAttendanceRowsTable> {
  $$PendingAttendanceRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get sessionId =>
      $composableBuilder(column: $table.sessionId, builder: (column) => column);

  GeneratedColumn<String> get itemsJson =>
      $composableBuilder(column: $table.itemsJson, builder: (column) => column);

  GeneratedColumn<DateTime> get queuedAt =>
      $composableBuilder(column: $table.queuedAt, builder: (column) => column);
}

class $$PendingAttendanceRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PendingAttendanceRowsTable,
          PendingAttendanceRow,
          $$PendingAttendanceRowsTableFilterComposer,
          $$PendingAttendanceRowsTableOrderingComposer,
          $$PendingAttendanceRowsTableAnnotationComposer,
          $$PendingAttendanceRowsTableCreateCompanionBuilder,
          $$PendingAttendanceRowsTableUpdateCompanionBuilder,
          (
            PendingAttendanceRow,
            BaseReferences<
              _$AppDatabase,
              $PendingAttendanceRowsTable,
              PendingAttendanceRow
            >,
          ),
          PendingAttendanceRow,
          PrefetchHooks Function()
        > {
  $$PendingAttendanceRowsTableTableManager(
    _$AppDatabase db,
    $PendingAttendanceRowsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PendingAttendanceRowsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$PendingAttendanceRowsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$PendingAttendanceRowsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> sessionId = const Value.absent(),
                Value<String> itemsJson = const Value.absent(),
                Value<DateTime> queuedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PendingAttendanceRowsCompanion(
                sessionId: sessionId,
                itemsJson: itemsJson,
                queuedAt: queuedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String sessionId,
                required String itemsJson,
                required DateTime queuedAt,
                Value<int> rowid = const Value.absent(),
              }) => PendingAttendanceRowsCompanion.insert(
                sessionId: sessionId,
                itemsJson: itemsJson,
                queuedAt: queuedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $PendingAttendanceRowsTable,
                    PendingAttendanceRow
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $PendingAttendanceRowsTable,
                    PendingAttendanceRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PendingAttendanceRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PendingAttendanceRowsTable,
      PendingAttendanceRow,
      $$PendingAttendanceRowsTableFilterComposer,
      $$PendingAttendanceRowsTableOrderingComposer,
      $$PendingAttendanceRowsTableAnnotationComposer,
      $$PendingAttendanceRowsTableCreateCompanionBuilder,
      $$PendingAttendanceRowsTableUpdateCompanionBuilder,
      (
        PendingAttendanceRow,
        BaseReferences<
          _$AppDatabase,
          $PendingAttendanceRowsTable,
          PendingAttendanceRow
        >,
      ),
      PendingAttendanceRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$PendingAttendanceRowsTableTableManager get pendingAttendanceRows =>
      $$PendingAttendanceRowsTableTableManager(_db, _db.pendingAttendanceRows);
}
