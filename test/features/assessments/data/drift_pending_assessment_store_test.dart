import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/local/app_database.dart';
import 'package:al_riwaq/features/assessments/data/drift_pending_assessment_store.dart';
import 'package:al_riwaq/features/assessments/data/pending_assessment_store.dart';
import 'package:al_riwaq/features/assessments/domain/assessment_patch.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final at = DateTime.utc(2026, 12, 14, 13);

  test('keeps new and edited assessments, oldest first', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final store = DriftPendingAssessmentStore(db);

    await store.put(
      PendingAssessment.edit(
        'a1',
        AssessmentPatch(
          AssessmentUpdate(grade: Grade.good),
          clear: {AssessmentField.notes},
        ),
        queuedAt: at.add(const Duration(minutes: 1)),
      ),
    );
    final body = AssessmentCreate(
      studentId: 'yusuf',
      type: AssessmentType.recitation,
      scores: [AssessmentScoreInput(criterion: 'tajweed', score: 4)],
    );
    await store.put(PendingAssessment.create('k1', body, queuedAt: at));

    final [created, edited] = await store.all();
    expect(created.assessmentId, isNull);
    expect(created.createBody, body);
    expect(edited.assessmentId, 'a1');
    expect(edited.patch.body.grade, Grade.good);
    expect(edited.patch.clear, {AssessmentField.notes});

    await store.remove('k1');
    expect(await store.find('k1'), isNull);
    expect(await store.all(), hasLength(1));
  });

  test('a later patch wins over an earlier one, clearing included', () {
    final merged = AssessmentPatch(AssessmentUpdate(surah: 67, notes: 'First'))
        .merge(
          AssessmentPatch(
            AssessmentUpdate(notes: 'Second'),
            clear: {AssessmentField.surah},
          ),
        );
    expect(merged.toJson(), {'surah': null, 'notes': 'Second'});
  });

  test('upgrading from version 1 keeps queued attendance', () async {
    final db = AppDatabase(
      NativeDatabase.memory(
        setup: (raw) => raw
          ..execute(
            'CREATE TABLE pending_attendance_rows (session_id TEXT NOT NULL '
            'PRIMARY KEY, items_json TEXT NOT NULL, '
            'queued_at INTEGER NOT NULL)',
          )
          ..execute("INSERT INTO pending_attendance_rows VALUES ('s1','[]',0)")
          ..execute('PRAGMA user_version = 1'),
      ),
    );
    addTearDown(db.close);

    expect(await DriftPendingAssessmentStore(db).all(), isEmpty);
    final rows = await db.select(db.pendingAttendanceRows).get();
    expect(rows.single.sessionId, 's1');
  });
}
