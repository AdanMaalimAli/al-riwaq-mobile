import 'package:al_riwaq/core/data/local/app_database.dart';
import 'package:al_riwaq/features/assessments/data/pending_assessment_store.dart';
import 'package:drift/drift.dart';

/// [PendingAssessmentStore] in the app's SQLite database.
class DriftPendingAssessmentStore implements PendingAssessmentStore {
  new(this.db);

  final AppDatabase db;

  @override
  Future<List<PendingAssessment>> all() async {
    final rows = await (db.select(
      db.pendingAssessmentRows,
    )..orderBy([(t) => OrderingTerm.asc(t.queuedAt)])).get();
    return rows.map(_fromRow).toList();
  }

  @override
  Future<PendingAssessment?> find(String key) async {
    final row = await (db.select(
      db.pendingAssessmentRows,
    )..where((t) => t.key.equals(key))).getSingleOrNull();
    return row == null ? null : _fromRow(row);
  }

  @override
  Future<void> put(PendingAssessment pending) => db
      .into(db.pendingAssessmentRows)
      .insertOnConflictUpdate(
        PendingAssessmentRowsCompanion.insert(
          key: pending.key,
          assessmentId: Value(pending.assessmentId),
          bodyJson: pending.bodyJson,
          queuedAt: pending.queuedAt,
        ),
      );

  @override
  Future<void> remove(String key) => (db.delete(
    db.pendingAssessmentRows,
  )..where((t) => t.key.equals(key))).go();

  static PendingAssessment _fromRow(PendingAssessmentRow row) =>
      PendingAssessment(
        key: row.key,
        assessmentId: row.assessmentId,
        bodyJson: row.bodyJson,
        queuedAt: row.queuedAt,
      );
}
