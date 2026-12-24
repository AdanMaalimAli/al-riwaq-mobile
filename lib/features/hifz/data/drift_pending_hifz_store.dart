import 'package:al_riwaq/core/data/local/app_database.dart';
import 'package:al_riwaq/features/hifz/data/pending_hifz_store.dart';
import 'package:drift/drift.dart';

/// [PendingHifzStore] in the app's SQLite database.
class DriftPendingHifzStore implements PendingHifzStore {
  new(this.db);

  final AppDatabase db;

  @override
  Future<List<PendingHifz>> all() async {
    final rows = await (db.select(
      db.pendingHifzRows,
    )..orderBy([(t) => OrderingTerm.asc(t.queuedAt)])).get();
    return rows.map(_fromRow).toList();
  }

  @override
  Future<PendingHifz?> find(String key) async {
    final row = await (db.select(
      db.pendingHifzRows,
    )..where((t) => t.key.equals(key))).getSingleOrNull();
    return row == null ? null : _fromRow(row);
  }

  @override
  Future<void> put(PendingHifz pending) => db
      .into(db.pendingHifzRows)
      .insertOnConflictUpdate(
        PendingHifzRowsCompanion.insert(
          key: pending.key,
          operation: pending.operation.name,
          studentId: pending.studentId,
          recordId: Value(pending.recordId),
          bodyJson: pending.bodyJson,
          queuedAt: pending.queuedAt,
        ),
      );

  @override
  Future<void> remove(String key) =>
      (db.delete(db.pendingHifzRows)..where((t) => t.key.equals(key))).go();

  static PendingHifz _fromRow(PendingHifzRow row) => PendingHifz(
    key: row.key,
    operation: HifzOperation.values.byName(row.operation),
    studentId: row.studentId,
    recordId: row.recordId,
    bodyJson: row.bodyJson,
    queuedAt: row.queuedAt,
  );
}
