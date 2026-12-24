import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/assessments/data/mock_assessments_repository.dart';
import 'package:al_riwaq/features/assessments/domain/assessment_patch.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/mock_data.dart';

void main() {
  late MockDb db;
  late MockAssessmentsRepository repo;

  setUp(() {
    db = seededDb();
    repo = MockAssessmentsRepository(db, latency: Duration.zero);
  });

  AssessmentCreate recitation({int? ayahFrom = 1, int? ayahTo = 15}) =>
      AssessmentCreate(
        studentId: 'user_ibrahim',
        type: AssessmentType.recitation,
        courseId: 'course_tajweed2',
        title: 'Surah Al-Mulk',
        surah: 67,
        ayahFrom: ayahFrom,
        ayahTo: ayahTo,
        grade: Grade.good,
        sharedWithParent: true,
        scores: [
          AssessmentScoreInput(criterion: 'tajweed', score: 4),
          AssessmentScoreInput(criterion: 'fluency', score: 5),
        ],
      );

  group('listAssessments', () {
    test('returns the 25 seeded assessments, newest first', () async {
      final page = ok(await repo.listAssessments(limit: 100));

      expect(page.items, hasLength(25));
      final dates = page.items.map((a) => a.createdAt).toList();
      expect(dates, [...dates]..sort((a, b) => b.compareTo(a)));
    });

    test('filters by student and type', () async {
      final yusuf = ok(await repo.listAssessments(studentId: 'user_yusuf'));
      expect(yusuf.items, hasLength(4));

      final oral = ok(await repo.listAssessments(type: AssessmentType.oral));
      expect(oral.items.single.student.firstName, 'Hafsa');
    });
  });

  group('createAssessment', () {
    test('creates with scores and shows up in the list', () async {
      final created = ok(await repo.createAssessment(recitation()));

      expect(created.tutorId, MockDb.tutorId);
      expect(created.student.firstName, 'Ibrahim');
      expect(created.scores.map((s) => (s.criterion, s.score)), [
        ('tajweed', 4),
        ('fluency', 5),
      ]);
      expect(created.createdAt, seedNow);
      final list = ok(await repo.listAssessments(studentId: 'user_ibrahim'));
      expect(list.items.first.id, created.id);
    });

    test('the same Idempotency-Key does not create twice', () async {
      final first = ok(
        await repo.createAssessment(recitation(), idempotencyKey: 'k1'),
      );
      final retry = ok(
        await repo.createAssessment(recitation(), idempotencyKey: 'k1'),
      );

      expect(retry.id, first.id);
      expect(ok(await repo.listAssessments(limit: 100)).items, hasLength(26));
    });

    test('ayahTo before ayahFrom is VALIDATION_FAILED', () async {
      expect(
        err(await repo.createAssessment(recitation(ayahFrom: 10, ayahTo: 2))),
        isServerFailure('VALIDATION_FAILED'),
      );
    });

    test('ayahTo without ayahFrom is VALIDATION_FAILED', () async {
      expect(
        err(await repo.createAssessment(recitation(ayahFrom: null))),
        isServerFailure('VALIDATION_FAILED'),
      );
    });

    test('an ayah past the end of the surah is VALIDATION_FAILED', () async {
      expect(
        err(await repo.createAssessment(recitation(ayahTo: 31))),
        isServerFailure('VALIDATION_FAILED'),
      );
    });

    test('a student outside the tutor classes is NotFound', () async {
      final body = AssessmentCreate(
        studentId: 'user_ali_hassan',
        type: AssessmentType.oral,
      );
      expect(err(await repo.createAssessment(body)), isA<NotFoundFailure>());
    });
  });

  group('get and update', () {
    test('get returns the assessment; unknown is NotFound', () async {
      final created = ok(await repo.createAssessment(recitation()));

      expect(ok(await repo.getAssessment(created.id)), created);
      expect(err(await repo.getAssessment('nope')), isA<NotFoundFailure>());
    });

    test('update changes only the fields sent', () async {
      final created = ok(await repo.createAssessment(recitation()));

      final updated = ok(
        await repo.updateAssessment(
          created.id,
          AssessmentUpdate(grade: Grade.excellent),
        ),
      );

      expect(updated.grade, Grade.excellent);
      expect(updated.title, created.title);
      expect(updated.scores, created.scores);
    });

    test('clear empties nullable fields', () async {
      final created = ok(await repo.createAssessment(recitation()));

      final updated = ok(
        await repo.updateAssessment(
          created.id,
          AssessmentUpdate(),
          clear: {
            AssessmentField.surah,
            AssessmentField.ayahFrom,
            AssessmentField.ayahTo,
          },
        ),
      );

      expect(updated.surah, isNull);
      expect(updated.ayahFrom, isNull);
      expect(updated.title, created.title);
    });

    test('scores replace the whole set', () async {
      final created = ok(await repo.createAssessment(recitation()));

      final updated = ok(
        await repo.updateAssessment(
          created.id,
          AssessmentUpdate(
            scores: [AssessmentScoreInput(criterion: 'makharij', score: 3)],
          ),
        ),
      );

      expect(updated.scores.single.criterion, 'makharij');
    });

    test('one from a course I do not teach the student is Forbidden', () async {
      final created = ok(await repo.createAssessment(recitation()));
      db.assessments[created.id] = created.copyWith(
        courseId: 'course_hifz30', // Omar teaches Ibrahim Hifz.
      );
      expect(ok(await repo.getAssessment(created.id)).canEdit, isFalse);

      expect(
        err(
          await repo.updateAssessment(
            created.id,
            AssessmentUpdate(grade: Grade.good),
          ),
        ),
        isA<ForbiddenFailure>(),
      );
    });
  });
}
