import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

part 'app_database.g.dart';

/// Attendance saved offline (`PendingAttendanceStore`), one row per session.
class PendingAttendanceRows extends Table {
  TextColumn get sessionId => text()();

  /// `AttendanceUpsertItem`s as a JSON array.
  TextColumn get itemsJson => text()();

  DateTimeColumn get queuedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {sessionId};
}

/// Assessments saved offline (`PendingAssessmentStore`): one row per new
/// assessment, one per edited one.
class PendingAssessmentRows extends Table {
  TextColumn get key => text()();

  /// The edited assessment; null for a new one.
  TextColumn get assessmentId => text().nullable()();

  /// The `POST` or `PATCH` body.
  TextColumn get bodyJson => text()();

  DateTimeColumn get queuedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {key};
}

/// Hifz records saved, edited or deleted offline (`PendingHifzStore`).
class PendingHifzRows extends Table {
  TextColumn get key => text()();

  /// `HifzOperation.name`.
  TextColumn get operation => text()();
  TextColumn get studentId => text()();

  /// Null for a new record.
  TextColumn get recordId => text().nullable()();

  /// The `POST` or `PATCH` body; "{}" for a delete.
  TextColumn get bodyJson => text()();

  DateTimeColumn get queuedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {key};
}

/// Chat messages waiting to be sent (`PendingMessageStore`).
class PendingMessageRows extends Table {
  /// The idempotency key.
  TextColumn get key => text()();
  TextColumn get conversationId => text()();
  TextColumn get body => text()();
  DateTimeColumn get queuedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {key};
}

/// Settings of this device (`DeviceSettings`).
class SettingRows extends Table {
  /// `SettingKey.name`.
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column<Object>> get primaryKey => {key};
}

/// The app's local SQLite database (drift): offline queues and settings.
@DriftDatabase(
  tables: [
    PendingAttendanceRows,
    PendingAssessmentRows,
    PendingHifzRows,
    PendingMessageRows,
    SettingRows,
  ],
)
class AppDatabase extends _$AppDatabase {
  new(super.e);

  /// The database file in the app's documents directory.
  factory onDevice() => AppDatabase(driftDatabase(name: 'al_riwaq'));

  @override
  int get schemaVersion => 5;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onUpgrade: (m, from, to) async {
      if (from < 2) await m.createTable(pendingAssessmentRows);
      if (from < 3) await m.createTable(pendingHifzRows);
      if (from < 4) await m.createTable(pendingMessageRows);
      if (from < 5) await m.createTable(settingRows);
    },
  );
}

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase.onDevice();
  ref.onDispose(db.close);
  return db;
});
