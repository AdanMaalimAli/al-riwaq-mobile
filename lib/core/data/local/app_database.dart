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

/// The app's local SQLite database (drift). Only the offline queue for now.
@DriftDatabase(tables: [PendingAttendanceRows])
class AppDatabase extends _$AppDatabase {
  new(super.e);

  /// The database file in the app's documents directory.
  factory onDevice() => AppDatabase(driftDatabase(name: 'al_riwaq'));

  @override
  int get schemaVersion => 1;
}

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase.onDevice();
  ref.onDispose(db.close);
  return db;
});
