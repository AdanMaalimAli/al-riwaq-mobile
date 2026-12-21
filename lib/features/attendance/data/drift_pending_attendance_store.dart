import 'dart:convert';

import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/local/app_database.dart';
import 'package:al_riwaq/features/attendance/data/pending_attendance_store.dart';
import 'package:drift/drift.dart';

/// [PendingAttendanceStore] in the app's SQLite database.
class DriftPendingAttendanceStore implements PendingAttendanceStore {
  new(this.db);

  final AppDatabase db;

  @override
  Future<List<PendingAttendance>> all() async {
    final rows = await (db.select(
      db.pendingAttendanceRows,
    )..orderBy([(t) => OrderingTerm.asc(t.queuedAt)])).get();
    return rows.map(_fromRow).toList();
  }

  @override
  Future<PendingAttendance?> forSession(String sessionId) async {
    final row = await (db.select(
      db.pendingAttendanceRows,
    )..where((t) => t.sessionId.equals(sessionId))).getSingleOrNull();
    return row == null ? null : _fromRow(row);
  }

  @override
  Future<void> put(String sessionId, List<AttendanceUpsertItem> items) =>
      db.transaction(() async {
        final before = await forSession(sessionId);
        final merged = mergeAttendanceItems(before?.items ?? const [], items);
        await db
            .into(db.pendingAttendanceRows)
            .insertOnConflictUpdate(
              PendingAttendanceRowsCompanion.insert(
                sessionId: sessionId,
                itemsJson: jsonEncode([for (final i in merged) i.toJson()]),
                queuedAt: before?.queuedAt ?? DateTime.now().toUtc(),
              ),
            );
      });

  @override
  Future<void> remove(String sessionId) => (db.delete(
    db.pendingAttendanceRows,
  )..where((t) => t.sessionId.equals(sessionId))).go();

  static PendingAttendance _fromRow(PendingAttendanceRow row) =>
      PendingAttendance(
        sessionId: row.sessionId,
        items: [
          for (final json in jsonDecode(row.itemsJson) as List<dynamic>)
            AttendanceUpsertItem.fromJson(json as Map<String, dynamic>),
        ],
        queuedAt: row.queuedAt,
      );
}
