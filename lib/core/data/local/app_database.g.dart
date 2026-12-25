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

class $PendingAssessmentRowsTable extends PendingAssessmentRows
    with TableInfo<$PendingAssessmentRowsTable, PendingAssessmentRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PendingAssessmentRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _assessmentIdMeta = const VerificationMeta(
    'assessmentId',
  );
  @override
  late final GeneratedColumn<String> assessmentId = GeneratedColumn<String>(
    'assessment_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bodyJsonMeta = const VerificationMeta(
    'bodyJson',
  );
  @override
  late final GeneratedColumn<String> bodyJson = GeneratedColumn<String>(
    'body_json',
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
  List<GeneratedColumn> get $columns => [key, assessmentId, bodyJson, queuedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pending_assessment_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<PendingAssessmentRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('assessment_id')) {
      context.handle(
        _assessmentIdMeta,
        assessmentId.isAcceptableOrUnknown(
          data['assessment_id']!,
          _assessmentIdMeta,
        ),
      );
    }
    if (data.containsKey('body_json')) {
      context.handle(
        _bodyJsonMeta,
        bodyJson.isAcceptableOrUnknown(data['body_json']!, _bodyJsonMeta),
      );
    } else if (isInserting) {
      context.missing(_bodyJsonMeta);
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
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  PendingAssessmentRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PendingAssessmentRow(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      assessmentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}assessment_id'],
      ),
      bodyJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body_json'],
      )!,
      queuedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}queued_at'],
      )!,
    );
  }

  @override
  $PendingAssessmentRowsTable createAlias(String alias) {
    return $PendingAssessmentRowsTable(attachedDatabase, alias);
  }
}

class PendingAssessmentRow extends DataClass
    implements Insertable<PendingAssessmentRow> {
  final String key;

  /// The edited assessment; null for a new one.
  final String? assessmentId;

  /// The `POST` or `PATCH` body.
  final String bodyJson;
  final DateTime queuedAt;
  const PendingAssessmentRow({
    required this.key,
    this.assessmentId,
    required this.bodyJson,
    required this.queuedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    if (!nullToAbsent || assessmentId != null) {
      map['assessment_id'] = Variable<String>(assessmentId);
    }
    map['body_json'] = Variable<String>(bodyJson);
    map['queued_at'] = Variable<DateTime>(queuedAt);
    return map;
  }

  PendingAssessmentRowsCompanion toCompanion(bool nullToAbsent) {
    return PendingAssessmentRowsCompanion(
      key: Value(key),
      assessmentId: assessmentId == null && nullToAbsent
          ? const Value.absent()
          : Value(assessmentId),
      bodyJson: Value(bodyJson),
      queuedAt: Value(queuedAt),
    );
  }

  factory PendingAssessmentRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PendingAssessmentRow(
      key: serializer.fromJson<String>(json['key']),
      assessmentId: serializer.fromJson<String?>(json['assessmentId']),
      bodyJson: serializer.fromJson<String>(json['bodyJson']),
      queuedAt: serializer.fromJson<DateTime>(json['queuedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'assessmentId': serializer.toJson<String?>(assessmentId),
      'bodyJson': serializer.toJson<String>(bodyJson),
      'queuedAt': serializer.toJson<DateTime>(queuedAt),
    };
  }

  PendingAssessmentRow copyWith({
    String? key,
    Value<String?> assessmentId = const Value.absent(),
    String? bodyJson,
    DateTime? queuedAt,
  }) => PendingAssessmentRow(
    key: key ?? this.key,
    assessmentId: assessmentId.present ? assessmentId.value : this.assessmentId,
    bodyJson: bodyJson ?? this.bodyJson,
    queuedAt: queuedAt ?? this.queuedAt,
  );
  PendingAssessmentRow copyWithCompanion(PendingAssessmentRowsCompanion data) {
    return PendingAssessmentRow(
      key: data.key.present ? data.key.value : this.key,
      assessmentId: data.assessmentId.present
          ? data.assessmentId.value
          : this.assessmentId,
      bodyJson: data.bodyJson.present ? data.bodyJson.value : this.bodyJson,
      queuedAt: data.queuedAt.present ? data.queuedAt.value : this.queuedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PendingAssessmentRow(')
          ..write('key: $key, ')
          ..write('assessmentId: $assessmentId, ')
          ..write('bodyJson: $bodyJson, ')
          ..write('queuedAt: $queuedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, assessmentId, bodyJson, queuedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PendingAssessmentRow &&
          other.key == this.key &&
          other.assessmentId == this.assessmentId &&
          other.bodyJson == this.bodyJson &&
          other.queuedAt == this.queuedAt);
}

class PendingAssessmentRowsCompanion
    extends UpdateCompanion<PendingAssessmentRow> {
  final Value<String> key;
  final Value<String?> assessmentId;
  final Value<String> bodyJson;
  final Value<DateTime> queuedAt;
  final Value<int> rowid;
  const PendingAssessmentRowsCompanion({
    this.key = const Value.absent(),
    this.assessmentId = const Value.absent(),
    this.bodyJson = const Value.absent(),
    this.queuedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PendingAssessmentRowsCompanion.insert({
    required String key,
    this.assessmentId = const Value.absent(),
    required String bodyJson,
    required DateTime queuedAt,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       bodyJson = Value(bodyJson),
       queuedAt = Value(queuedAt);
  static Insertable<PendingAssessmentRow> custom({
    Expression<String>? key,
    Expression<String>? assessmentId,
    Expression<String>? bodyJson,
    Expression<DateTime>? queuedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (assessmentId != null) 'assessment_id': assessmentId,
      if (bodyJson != null) 'body_json': bodyJson,
      if (queuedAt != null) 'queued_at': queuedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PendingAssessmentRowsCompanion copyWith({
    Value<String>? key,
    Value<String?>? assessmentId,
    Value<String>? bodyJson,
    Value<DateTime>? queuedAt,
    Value<int>? rowid,
  }) {
    return PendingAssessmentRowsCompanion(
      key: key ?? this.key,
      assessmentId: assessmentId ?? this.assessmentId,
      bodyJson: bodyJson ?? this.bodyJson,
      queuedAt: queuedAt ?? this.queuedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (assessmentId.present) {
      map['assessment_id'] = Variable<String>(assessmentId.value);
    }
    if (bodyJson.present) {
      map['body_json'] = Variable<String>(bodyJson.value);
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
    return (StringBuffer('PendingAssessmentRowsCompanion(')
          ..write('key: $key, ')
          ..write('assessmentId: $assessmentId, ')
          ..write('bodyJson: $bodyJson, ')
          ..write('queuedAt: $queuedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PendingHifzRowsTable extends PendingHifzRows
    with TableInfo<$PendingHifzRowsTable, PendingHifzRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PendingHifzRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _operationMeta = const VerificationMeta(
    'operation',
  );
  @override
  late final GeneratedColumn<String> operation = GeneratedColumn<String>(
    'operation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _studentIdMeta = const VerificationMeta(
    'studentId',
  );
  @override
  late final GeneratedColumn<String> studentId = GeneratedColumn<String>(
    'student_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _recordIdMeta = const VerificationMeta(
    'recordId',
  );
  @override
  late final GeneratedColumn<String> recordId = GeneratedColumn<String>(
    'record_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bodyJsonMeta = const VerificationMeta(
    'bodyJson',
  );
  @override
  late final GeneratedColumn<String> bodyJson = GeneratedColumn<String>(
    'body_json',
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
  List<GeneratedColumn> get $columns => [
    key,
    operation,
    studentId,
    recordId,
    bodyJson,
    queuedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pending_hifz_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<PendingHifzRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('operation')) {
      context.handle(
        _operationMeta,
        operation.isAcceptableOrUnknown(data['operation']!, _operationMeta),
      );
    } else if (isInserting) {
      context.missing(_operationMeta);
    }
    if (data.containsKey('student_id')) {
      context.handle(
        _studentIdMeta,
        studentId.isAcceptableOrUnknown(data['student_id']!, _studentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_studentIdMeta);
    }
    if (data.containsKey('record_id')) {
      context.handle(
        _recordIdMeta,
        recordId.isAcceptableOrUnknown(data['record_id']!, _recordIdMeta),
      );
    }
    if (data.containsKey('body_json')) {
      context.handle(
        _bodyJsonMeta,
        bodyJson.isAcceptableOrUnknown(data['body_json']!, _bodyJsonMeta),
      );
    } else if (isInserting) {
      context.missing(_bodyJsonMeta);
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
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  PendingHifzRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PendingHifzRow(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      operation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operation'],
      )!,
      studentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}student_id'],
      )!,
      recordId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}record_id'],
      ),
      bodyJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body_json'],
      )!,
      queuedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}queued_at'],
      )!,
    );
  }

  @override
  $PendingHifzRowsTable createAlias(String alias) {
    return $PendingHifzRowsTable(attachedDatabase, alias);
  }
}

class PendingHifzRow extends DataClass implements Insertable<PendingHifzRow> {
  final String key;

  /// `HifzOperation.name`.
  final String operation;
  final String studentId;

  /// Null for a new record.
  final String? recordId;

  /// The `POST` or `PATCH` body; "{}" for a delete.
  final String bodyJson;
  final DateTime queuedAt;
  const PendingHifzRow({
    required this.key,
    required this.operation,
    required this.studentId,
    this.recordId,
    required this.bodyJson,
    required this.queuedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['operation'] = Variable<String>(operation);
    map['student_id'] = Variable<String>(studentId);
    if (!nullToAbsent || recordId != null) {
      map['record_id'] = Variable<String>(recordId);
    }
    map['body_json'] = Variable<String>(bodyJson);
    map['queued_at'] = Variable<DateTime>(queuedAt);
    return map;
  }

  PendingHifzRowsCompanion toCompanion(bool nullToAbsent) {
    return PendingHifzRowsCompanion(
      key: Value(key),
      operation: Value(operation),
      studentId: Value(studentId),
      recordId: recordId == null && nullToAbsent
          ? const Value.absent()
          : Value(recordId),
      bodyJson: Value(bodyJson),
      queuedAt: Value(queuedAt),
    );
  }

  factory PendingHifzRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PendingHifzRow(
      key: serializer.fromJson<String>(json['key']),
      operation: serializer.fromJson<String>(json['operation']),
      studentId: serializer.fromJson<String>(json['studentId']),
      recordId: serializer.fromJson<String?>(json['recordId']),
      bodyJson: serializer.fromJson<String>(json['bodyJson']),
      queuedAt: serializer.fromJson<DateTime>(json['queuedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'operation': serializer.toJson<String>(operation),
      'studentId': serializer.toJson<String>(studentId),
      'recordId': serializer.toJson<String?>(recordId),
      'bodyJson': serializer.toJson<String>(bodyJson),
      'queuedAt': serializer.toJson<DateTime>(queuedAt),
    };
  }

  PendingHifzRow copyWith({
    String? key,
    String? operation,
    String? studentId,
    Value<String?> recordId = const Value.absent(),
    String? bodyJson,
    DateTime? queuedAt,
  }) => PendingHifzRow(
    key: key ?? this.key,
    operation: operation ?? this.operation,
    studentId: studentId ?? this.studentId,
    recordId: recordId.present ? recordId.value : this.recordId,
    bodyJson: bodyJson ?? this.bodyJson,
    queuedAt: queuedAt ?? this.queuedAt,
  );
  PendingHifzRow copyWithCompanion(PendingHifzRowsCompanion data) {
    return PendingHifzRow(
      key: data.key.present ? data.key.value : this.key,
      operation: data.operation.present ? data.operation.value : this.operation,
      studentId: data.studentId.present ? data.studentId.value : this.studentId,
      recordId: data.recordId.present ? data.recordId.value : this.recordId,
      bodyJson: data.bodyJson.present ? data.bodyJson.value : this.bodyJson,
      queuedAt: data.queuedAt.present ? data.queuedAt.value : this.queuedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PendingHifzRow(')
          ..write('key: $key, ')
          ..write('operation: $operation, ')
          ..write('studentId: $studentId, ')
          ..write('recordId: $recordId, ')
          ..write('bodyJson: $bodyJson, ')
          ..write('queuedAt: $queuedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(key, operation, studentId, recordId, bodyJson, queuedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PendingHifzRow &&
          other.key == this.key &&
          other.operation == this.operation &&
          other.studentId == this.studentId &&
          other.recordId == this.recordId &&
          other.bodyJson == this.bodyJson &&
          other.queuedAt == this.queuedAt);
}

class PendingHifzRowsCompanion extends UpdateCompanion<PendingHifzRow> {
  final Value<String> key;
  final Value<String> operation;
  final Value<String> studentId;
  final Value<String?> recordId;
  final Value<String> bodyJson;
  final Value<DateTime> queuedAt;
  final Value<int> rowid;
  const PendingHifzRowsCompanion({
    this.key = const Value.absent(),
    this.operation = const Value.absent(),
    this.studentId = const Value.absent(),
    this.recordId = const Value.absent(),
    this.bodyJson = const Value.absent(),
    this.queuedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PendingHifzRowsCompanion.insert({
    required String key,
    required String operation,
    required String studentId,
    this.recordId = const Value.absent(),
    required String bodyJson,
    required DateTime queuedAt,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       operation = Value(operation),
       studentId = Value(studentId),
       bodyJson = Value(bodyJson),
       queuedAt = Value(queuedAt);
  static Insertable<PendingHifzRow> custom({
    Expression<String>? key,
    Expression<String>? operation,
    Expression<String>? studentId,
    Expression<String>? recordId,
    Expression<String>? bodyJson,
    Expression<DateTime>? queuedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (operation != null) 'operation': operation,
      if (studentId != null) 'student_id': studentId,
      if (recordId != null) 'record_id': recordId,
      if (bodyJson != null) 'body_json': bodyJson,
      if (queuedAt != null) 'queued_at': queuedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PendingHifzRowsCompanion copyWith({
    Value<String>? key,
    Value<String>? operation,
    Value<String>? studentId,
    Value<String?>? recordId,
    Value<String>? bodyJson,
    Value<DateTime>? queuedAt,
    Value<int>? rowid,
  }) {
    return PendingHifzRowsCompanion(
      key: key ?? this.key,
      operation: operation ?? this.operation,
      studentId: studentId ?? this.studentId,
      recordId: recordId ?? this.recordId,
      bodyJson: bodyJson ?? this.bodyJson,
      queuedAt: queuedAt ?? this.queuedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (operation.present) {
      map['operation'] = Variable<String>(operation.value);
    }
    if (studentId.present) {
      map['student_id'] = Variable<String>(studentId.value);
    }
    if (recordId.present) {
      map['record_id'] = Variable<String>(recordId.value);
    }
    if (bodyJson.present) {
      map['body_json'] = Variable<String>(bodyJson.value);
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
    return (StringBuffer('PendingHifzRowsCompanion(')
          ..write('key: $key, ')
          ..write('operation: $operation, ')
          ..write('studentId: $studentId, ')
          ..write('recordId: $recordId, ')
          ..write('bodyJson: $bodyJson, ')
          ..write('queuedAt: $queuedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PendingMessageRowsTable extends PendingMessageRows
    with TableInfo<$PendingMessageRowsTable, PendingMessageRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PendingMessageRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _conversationIdMeta = const VerificationMeta(
    'conversationId',
  );
  @override
  late final GeneratedColumn<String> conversationId = GeneratedColumn<String>(
    'conversation_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
    'body',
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
  List<GeneratedColumn> get $columns => [key, conversationId, body, queuedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pending_message_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<PendingMessageRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('conversation_id')) {
      context.handle(
        _conversationIdMeta,
        conversationId.isAcceptableOrUnknown(
          data['conversation_id']!,
          _conversationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_conversationIdMeta);
    }
    if (data.containsKey('body')) {
      context.handle(
        _bodyMeta,
        body.isAcceptableOrUnknown(data['body']!, _bodyMeta),
      );
    } else if (isInserting) {
      context.missing(_bodyMeta);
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
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  PendingMessageRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PendingMessageRow(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      conversationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}conversation_id'],
      )!,
      body: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body'],
      )!,
      queuedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}queued_at'],
      )!,
    );
  }

  @override
  $PendingMessageRowsTable createAlias(String alias) {
    return $PendingMessageRowsTable(attachedDatabase, alias);
  }
}

class PendingMessageRow extends DataClass
    implements Insertable<PendingMessageRow> {
  /// The idempotency key.
  final String key;
  final String conversationId;
  final String body;
  final DateTime queuedAt;
  const PendingMessageRow({
    required this.key,
    required this.conversationId,
    required this.body,
    required this.queuedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['conversation_id'] = Variable<String>(conversationId);
    map['body'] = Variable<String>(body);
    map['queued_at'] = Variable<DateTime>(queuedAt);
    return map;
  }

  PendingMessageRowsCompanion toCompanion(bool nullToAbsent) {
    return PendingMessageRowsCompanion(
      key: Value(key),
      conversationId: Value(conversationId),
      body: Value(body),
      queuedAt: Value(queuedAt),
    );
  }

  factory PendingMessageRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PendingMessageRow(
      key: serializer.fromJson<String>(json['key']),
      conversationId: serializer.fromJson<String>(json['conversationId']),
      body: serializer.fromJson<String>(json['body']),
      queuedAt: serializer.fromJson<DateTime>(json['queuedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'conversationId': serializer.toJson<String>(conversationId),
      'body': serializer.toJson<String>(body),
      'queuedAt': serializer.toJson<DateTime>(queuedAt),
    };
  }

  PendingMessageRow copyWith({
    String? key,
    String? conversationId,
    String? body,
    DateTime? queuedAt,
  }) => PendingMessageRow(
    key: key ?? this.key,
    conversationId: conversationId ?? this.conversationId,
    body: body ?? this.body,
    queuedAt: queuedAt ?? this.queuedAt,
  );
  PendingMessageRow copyWithCompanion(PendingMessageRowsCompanion data) {
    return PendingMessageRow(
      key: data.key.present ? data.key.value : this.key,
      conversationId: data.conversationId.present
          ? data.conversationId.value
          : this.conversationId,
      body: data.body.present ? data.body.value : this.body,
      queuedAt: data.queuedAt.present ? data.queuedAt.value : this.queuedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PendingMessageRow(')
          ..write('key: $key, ')
          ..write('conversationId: $conversationId, ')
          ..write('body: $body, ')
          ..write('queuedAt: $queuedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, conversationId, body, queuedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PendingMessageRow &&
          other.key == this.key &&
          other.conversationId == this.conversationId &&
          other.body == this.body &&
          other.queuedAt == this.queuedAt);
}

class PendingMessageRowsCompanion extends UpdateCompanion<PendingMessageRow> {
  final Value<String> key;
  final Value<String> conversationId;
  final Value<String> body;
  final Value<DateTime> queuedAt;
  final Value<int> rowid;
  const PendingMessageRowsCompanion({
    this.key = const Value.absent(),
    this.conversationId = const Value.absent(),
    this.body = const Value.absent(),
    this.queuedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PendingMessageRowsCompanion.insert({
    required String key,
    required String conversationId,
    required String body,
    required DateTime queuedAt,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       conversationId = Value(conversationId),
       body = Value(body),
       queuedAt = Value(queuedAt);
  static Insertable<PendingMessageRow> custom({
    Expression<String>? key,
    Expression<String>? conversationId,
    Expression<String>? body,
    Expression<DateTime>? queuedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (conversationId != null) 'conversation_id': conversationId,
      if (body != null) 'body': body,
      if (queuedAt != null) 'queued_at': queuedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PendingMessageRowsCompanion copyWith({
    Value<String>? key,
    Value<String>? conversationId,
    Value<String>? body,
    Value<DateTime>? queuedAt,
    Value<int>? rowid,
  }) {
    return PendingMessageRowsCompanion(
      key: key ?? this.key,
      conversationId: conversationId ?? this.conversationId,
      body: body ?? this.body,
      queuedAt: queuedAt ?? this.queuedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (conversationId.present) {
      map['conversation_id'] = Variable<String>(conversationId.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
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
    return (StringBuffer('PendingMessageRowsCompanion(')
          ..write('key: $key, ')
          ..write('conversationId: $conversationId, ')
          ..write('body: $body, ')
          ..write('queuedAt: $queuedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SettingRowsTable extends SettingRows
    with TableInfo<$SettingRowsTable, SettingRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SettingRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'setting_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<SettingRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  SettingRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SettingRow(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $SettingRowsTable createAlias(String alias) {
    return $SettingRowsTable(attachedDatabase, alias);
  }
}

class SettingRow extends DataClass implements Insertable<SettingRow> {
  /// `SettingKey.name`.
  final String key;
  final String value;
  const SettingRow({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  SettingRowsCompanion toCompanion(bool nullToAbsent) {
    return SettingRowsCompanion(key: Value(key), value: Value(value));
  }

  factory SettingRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SettingRow(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  SettingRow copyWith({String? key, String? value}) =>
      SettingRow(key: key ?? this.key, value: value ?? this.value);
  SettingRow copyWithCompanion(SettingRowsCompanion data) {
    return SettingRow(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SettingRow(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SettingRow &&
          other.key == this.key &&
          other.value == this.value);
}

class SettingRowsCompanion extends UpdateCompanion<SettingRow> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const SettingRowsCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SettingRowsCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value);
  static Insertable<SettingRow> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SettingRowsCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<int>? rowid,
  }) {
    return SettingRowsCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SettingRowsCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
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
  late final $PendingAssessmentRowsTable pendingAssessmentRows =
      $PendingAssessmentRowsTable(this);
  late final $PendingHifzRowsTable pendingHifzRows = $PendingHifzRowsTable(
    this,
  );
  late final $PendingMessageRowsTable pendingMessageRows =
      $PendingMessageRowsTable(this);
  late final $SettingRowsTable settingRows = $SettingRowsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    pendingAttendanceRows,
    pendingAssessmentRows,
    pendingHifzRows,
    pendingMessageRows,
    settingRows,
  ];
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
typedef $$PendingAssessmentRowsTableCreateCompanionBuilder =
    PendingAssessmentRowsCompanion Function({
      required String key,
      Value<String?> assessmentId,
      required String bodyJson,
      required DateTime queuedAt,
      Value<int> rowid,
    });
typedef $$PendingAssessmentRowsTableUpdateCompanionBuilder =
    PendingAssessmentRowsCompanion Function({
      Value<String> key,
      Value<String?> assessmentId,
      Value<String> bodyJson,
      Value<DateTime> queuedAt,
      Value<int> rowid,
    });

class $$PendingAssessmentRowsTableFilterComposer
    extends Composer<_$AppDatabase, $PendingAssessmentRowsTable> {
  $$PendingAssessmentRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get assessmentId => $composableBuilder(
    column: $table.assessmentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bodyJson => $composableBuilder(
    column: $table.bodyJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get queuedAt => $composableBuilder(
    column: $table.queuedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PendingAssessmentRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $PendingAssessmentRowsTable> {
  $$PendingAssessmentRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get assessmentId => $composableBuilder(
    column: $table.assessmentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bodyJson => $composableBuilder(
    column: $table.bodyJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get queuedAt => $composableBuilder(
    column: $table.queuedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PendingAssessmentRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PendingAssessmentRowsTable> {
  $$PendingAssessmentRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get assessmentId => $composableBuilder(
    column: $table.assessmentId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get bodyJson =>
      $composableBuilder(column: $table.bodyJson, builder: (column) => column);

  GeneratedColumn<DateTime> get queuedAt =>
      $composableBuilder(column: $table.queuedAt, builder: (column) => column);
}

class $$PendingAssessmentRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PendingAssessmentRowsTable,
          PendingAssessmentRow,
          $$PendingAssessmentRowsTableFilterComposer,
          $$PendingAssessmentRowsTableOrderingComposer,
          $$PendingAssessmentRowsTableAnnotationComposer,
          $$PendingAssessmentRowsTableCreateCompanionBuilder,
          $$PendingAssessmentRowsTableUpdateCompanionBuilder,
          (
            PendingAssessmentRow,
            BaseReferences<
              _$AppDatabase,
              $PendingAssessmentRowsTable,
              PendingAssessmentRow
            >,
          ),
          PendingAssessmentRow,
          PrefetchHooks Function()
        > {
  $$PendingAssessmentRowsTableTableManager(
    _$AppDatabase db,
    $PendingAssessmentRowsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PendingAssessmentRowsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$PendingAssessmentRowsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$PendingAssessmentRowsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> key = const Value.absent(),
                Value<String?> assessmentId = const Value.absent(),
                Value<String> bodyJson = const Value.absent(),
                Value<DateTime> queuedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PendingAssessmentRowsCompanion(
                key: key,
                assessmentId: assessmentId,
                bodyJson: bodyJson,
                queuedAt: queuedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String key,
                Value<String?> assessmentId = const Value.absent(),
                required String bodyJson,
                required DateTime queuedAt,
                Value<int> rowid = const Value.absent(),
              }) => PendingAssessmentRowsCompanion.insert(
                key: key,
                assessmentId: assessmentId,
                bodyJson: bodyJson,
                queuedAt: queuedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $PendingAssessmentRowsTable,
                    PendingAssessmentRow
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $PendingAssessmentRowsTable,
                    PendingAssessmentRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PendingAssessmentRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PendingAssessmentRowsTable,
      PendingAssessmentRow,
      $$PendingAssessmentRowsTableFilterComposer,
      $$PendingAssessmentRowsTableOrderingComposer,
      $$PendingAssessmentRowsTableAnnotationComposer,
      $$PendingAssessmentRowsTableCreateCompanionBuilder,
      $$PendingAssessmentRowsTableUpdateCompanionBuilder,
      (
        PendingAssessmentRow,
        BaseReferences<
          _$AppDatabase,
          $PendingAssessmentRowsTable,
          PendingAssessmentRow
        >,
      ),
      PendingAssessmentRow,
      PrefetchHooks Function()
    >;
typedef $$PendingHifzRowsTableCreateCompanionBuilder =
    PendingHifzRowsCompanion Function({
      required String key,
      required String operation,
      required String studentId,
      Value<String?> recordId,
      required String bodyJson,
      required DateTime queuedAt,
      Value<int> rowid,
    });
typedef $$PendingHifzRowsTableUpdateCompanionBuilder =
    PendingHifzRowsCompanion Function({
      Value<String> key,
      Value<String> operation,
      Value<String> studentId,
      Value<String?> recordId,
      Value<String> bodyJson,
      Value<DateTime> queuedAt,
      Value<int> rowid,
    });

class $$PendingHifzRowsTableFilterComposer
    extends Composer<_$AppDatabase, $PendingHifzRowsTable> {
  $$PendingHifzRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get studentId => $composableBuilder(
    column: $table.studentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recordId => $composableBuilder(
    column: $table.recordId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bodyJson => $composableBuilder(
    column: $table.bodyJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get queuedAt => $composableBuilder(
    column: $table.queuedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PendingHifzRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $PendingHifzRowsTable> {
  $$PendingHifzRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get studentId => $composableBuilder(
    column: $table.studentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recordId => $composableBuilder(
    column: $table.recordId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bodyJson => $composableBuilder(
    column: $table.bodyJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get queuedAt => $composableBuilder(
    column: $table.queuedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PendingHifzRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PendingHifzRowsTable> {
  $$PendingHifzRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get operation =>
      $composableBuilder(column: $table.operation, builder: (column) => column);

  GeneratedColumn<String> get studentId =>
      $composableBuilder(column: $table.studentId, builder: (column) => column);

  GeneratedColumn<String> get recordId =>
      $composableBuilder(column: $table.recordId, builder: (column) => column);

  GeneratedColumn<String> get bodyJson =>
      $composableBuilder(column: $table.bodyJson, builder: (column) => column);

  GeneratedColumn<DateTime> get queuedAt =>
      $composableBuilder(column: $table.queuedAt, builder: (column) => column);
}

class $$PendingHifzRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PendingHifzRowsTable,
          PendingHifzRow,
          $$PendingHifzRowsTableFilterComposer,
          $$PendingHifzRowsTableOrderingComposer,
          $$PendingHifzRowsTableAnnotationComposer,
          $$PendingHifzRowsTableCreateCompanionBuilder,
          $$PendingHifzRowsTableUpdateCompanionBuilder,
          (
            PendingHifzRow,
            BaseReferences<
              _$AppDatabase,
              $PendingHifzRowsTable,
              PendingHifzRow
            >,
          ),
          PendingHifzRow,
          PrefetchHooks Function()
        > {
  $$PendingHifzRowsTableTableManager(
    _$AppDatabase db,
    $PendingHifzRowsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PendingHifzRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PendingHifzRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PendingHifzRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> key = const Value.absent(),
                Value<String> operation = const Value.absent(),
                Value<String> studentId = const Value.absent(),
                Value<String?> recordId = const Value.absent(),
                Value<String> bodyJson = const Value.absent(),
                Value<DateTime> queuedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PendingHifzRowsCompanion(
                key: key,
                operation: operation,
                studentId: studentId,
                recordId: recordId,
                bodyJson: bodyJson,
                queuedAt: queuedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String key,
                required String operation,
                required String studentId,
                Value<String?> recordId = const Value.absent(),
                required String bodyJson,
                required DateTime queuedAt,
                Value<int> rowid = const Value.absent(),
              }) => PendingHifzRowsCompanion.insert(
                key: key,
                operation: operation,
                studentId: studentId,
                recordId: recordId,
                bodyJson: bodyJson,
                queuedAt: queuedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PendingHifzRowsTable, PendingHifzRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $PendingHifzRowsTable,
                    PendingHifzRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PendingHifzRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PendingHifzRowsTable,
      PendingHifzRow,
      $$PendingHifzRowsTableFilterComposer,
      $$PendingHifzRowsTableOrderingComposer,
      $$PendingHifzRowsTableAnnotationComposer,
      $$PendingHifzRowsTableCreateCompanionBuilder,
      $$PendingHifzRowsTableUpdateCompanionBuilder,
      (
        PendingHifzRow,
        BaseReferences<_$AppDatabase, $PendingHifzRowsTable, PendingHifzRow>,
      ),
      PendingHifzRow,
      PrefetchHooks Function()
    >;
typedef $$PendingMessageRowsTableCreateCompanionBuilder =
    PendingMessageRowsCompanion Function({
      required String key,
      required String conversationId,
      required String body,
      required DateTime queuedAt,
      Value<int> rowid,
    });
typedef $$PendingMessageRowsTableUpdateCompanionBuilder =
    PendingMessageRowsCompanion Function({
      Value<String> key,
      Value<String> conversationId,
      Value<String> body,
      Value<DateTime> queuedAt,
      Value<int> rowid,
    });

class $$PendingMessageRowsTableFilterComposer
    extends Composer<_$AppDatabase, $PendingMessageRowsTable> {
  $$PendingMessageRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get conversationId => $composableBuilder(
    column: $table.conversationId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get queuedAt => $composableBuilder(
    column: $table.queuedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PendingMessageRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $PendingMessageRowsTable> {
  $$PendingMessageRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get conversationId => $composableBuilder(
    column: $table.conversationId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get queuedAt => $composableBuilder(
    column: $table.queuedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PendingMessageRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PendingMessageRowsTable> {
  $$PendingMessageRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get conversationId => $composableBuilder(
    column: $table.conversationId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumn<DateTime> get queuedAt =>
      $composableBuilder(column: $table.queuedAt, builder: (column) => column);
}

class $$PendingMessageRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PendingMessageRowsTable,
          PendingMessageRow,
          $$PendingMessageRowsTableFilterComposer,
          $$PendingMessageRowsTableOrderingComposer,
          $$PendingMessageRowsTableAnnotationComposer,
          $$PendingMessageRowsTableCreateCompanionBuilder,
          $$PendingMessageRowsTableUpdateCompanionBuilder,
          (
            PendingMessageRow,
            BaseReferences<
              _$AppDatabase,
              $PendingMessageRowsTable,
              PendingMessageRow
            >,
          ),
          PendingMessageRow,
          PrefetchHooks Function()
        > {
  $$PendingMessageRowsTableTableManager(
    _$AppDatabase db,
    $PendingMessageRowsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PendingMessageRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PendingMessageRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PendingMessageRowsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> key = const Value.absent(),
                Value<String> conversationId = const Value.absent(),
                Value<String> body = const Value.absent(),
                Value<DateTime> queuedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PendingMessageRowsCompanion(
                key: key,
                conversationId: conversationId,
                body: body,
                queuedAt: queuedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String key,
                required String conversationId,
                required String body,
                required DateTime queuedAt,
                Value<int> rowid = const Value.absent(),
              }) => PendingMessageRowsCompanion.insert(
                key: key,
                conversationId: conversationId,
                body: body,
                queuedAt: queuedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PendingMessageRowsTable, PendingMessageRow>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $PendingMessageRowsTable,
                    PendingMessageRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PendingMessageRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PendingMessageRowsTable,
      PendingMessageRow,
      $$PendingMessageRowsTableFilterComposer,
      $$PendingMessageRowsTableOrderingComposer,
      $$PendingMessageRowsTableAnnotationComposer,
      $$PendingMessageRowsTableCreateCompanionBuilder,
      $$PendingMessageRowsTableUpdateCompanionBuilder,
      (
        PendingMessageRow,
        BaseReferences<
          _$AppDatabase,
          $PendingMessageRowsTable,
          PendingMessageRow
        >,
      ),
      PendingMessageRow,
      PrefetchHooks Function()
    >;
typedef $$SettingRowsTableCreateCompanionBuilder =
    SettingRowsCompanion Function({
      required String key,
      required String value,
      Value<int> rowid,
    });
typedef $$SettingRowsTableUpdateCompanionBuilder =
    SettingRowsCompanion Function({
      Value<String> key,
      Value<String> value,
      Value<int> rowid,
    });

class $$SettingRowsTableFilterComposer
    extends Composer<_$AppDatabase, $SettingRowsTable> {
  $$SettingRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SettingRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $SettingRowsTable> {
  $$SettingRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SettingRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SettingRowsTable> {
  $$SettingRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$SettingRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SettingRowsTable,
          SettingRow,
          $$SettingRowsTableFilterComposer,
          $$SettingRowsTableOrderingComposer,
          $$SettingRowsTableAnnotationComposer,
          $$SettingRowsTableCreateCompanionBuilder,
          $$SettingRowsTableUpdateCompanionBuilder,
          (
            SettingRow,
            BaseReferences<_$AppDatabase, $SettingRowsTable, SettingRow>,
          ),
          SettingRow,
          PrefetchHooks Function()
        > {
  $$SettingRowsTableTableManager(_$AppDatabase db, $SettingRowsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SettingRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SettingRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SettingRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> key = const Value.absent(),
            Value<String> value = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => SettingRowsCompanion(key: key, value: value, rowid: rowid),
          createCompanionCallback:
              ({
                required String key,
                required String value,
                Value<int> rowid = const Value.absent(),
              }) => SettingRowsCompanion.insert(
                key: key,
                value: value,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SettingRowsTable, SettingRow>(table),
                  BaseReferences<_$AppDatabase, $SettingRowsTable, SettingRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SettingRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SettingRowsTable,
      SettingRow,
      $$SettingRowsTableFilterComposer,
      $$SettingRowsTableOrderingComposer,
      $$SettingRowsTableAnnotationComposer,
      $$SettingRowsTableCreateCompanionBuilder,
      $$SettingRowsTableUpdateCompanionBuilder,
      (
        SettingRow,
        BaseReferences<_$AppDatabase, $SettingRowsTable, SettingRow>,
      ),
      SettingRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$PendingAttendanceRowsTableTableManager get pendingAttendanceRows =>
      $$PendingAttendanceRowsTableTableManager(_db, _db.pendingAttendanceRows);
  $$PendingAssessmentRowsTableTableManager get pendingAssessmentRows =>
      $$PendingAssessmentRowsTableTableManager(_db, _db.pendingAssessmentRows);
  $$PendingHifzRowsTableTableManager get pendingHifzRows =>
      $$PendingHifzRowsTableTableManager(_db, _db.pendingHifzRows);
  $$PendingMessageRowsTableTableManager get pendingMessageRows =>
      $$PendingMessageRowsTableTableManager(_db, _db.pendingMessageRows);
  $$SettingRowsTableTableManager get settingRows =>
      $$SettingRowsTableTableManager(_db, _db.settingRows);
}
