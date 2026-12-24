import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/students/data/mock_students_repository.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/mock_data.dart';

void main() {
  late MockStudentsRepository repo;

  setUp(
    () => repo = MockStudentsRepository(seededDb(), latency: Duration.zero),
  );

  group('listStudents', () {
    test("returns the tutor's 10 students, by first name", () async {
      final page = ok(await repo.listStudents());

      expect(page.items, hasLength(10));
      final names = page.items.map((s) => s.firstName!).toList();
      expect(names, [...names]..sort());
      expect(names, containsAll(['Yusuf', 'Maryam', 'Ibrahim', 'Hafsa']));
    });

    test('searches by name, case-insensitive', () async {
      final page = ok(await repo.listStudents(q: 'MARYAM'));
      expect(page.items.single.lastName, 'Abdi');
    });

    test('filters by course and by class group', () async {
      final tajweed = ok(await repo.listStudents(courseId: 'course_tajweed2'));
      expect(tajweed.items, hasLength(6));

      final hifzB = ok(await repo.listStudents(classGroupId: 'class_hifz_b'));
      expect(hifzB.items, hasLength(4));
    });

    test('rows carry enrollments and progress', () async {
      final page = ok(await repo.listStudents(q: 'yusuf ali'));
      final yusuf = page.items.single;

      expect(yusuf.enrollments, hasLength(2));
      expect(yusuf.progress.map((p) => p.course.title).toSet(), {
        'Hifz Juz 30',
        'Tajweed Level 2',
      });
    });
  });

  group('getStudent', () {
    test('includes guardians with a phone for "Call parent"', () async {
      final yusuf = ok(await repo.getStudent('user_yusuf'));

      final guardian = yusuf.parentLinks.single;
      expect(guardian.relation, 'father');
      expect(guardian.parent.firstName, 'Ali');
      expect(guardian.parent.phone, isNotNull);
    });

    test('a non-student (a parent) is NotFound', () async {
      expect(
        err(await repo.getStudent('user_ali_hassan')),
        isA<NotFoundFailure>(),
      );
    });
  });

  test(
    'every student has progress and 2-4 assessments; one has no parent',
    () async {
      final db = seededDb();
      final page = ok(await repo.listStudents());
      expect(page.total, 10);
      final withoutParent = <String>[];
      for (final s in page.items) {
        expect(s.progress, isNotEmpty, reason: s.id);
        final count = db.assessments.values
            .where((a) => a.studentId == s.id)
            .length;
        expect(count, inInclusiveRange(2, 4), reason: s.id);
        final detail = ok(await repo.getStudent(s.id));
        if (detail.parentLinks.isEmpty) withoutParent.add(s.id);
        expect(
          detail.attendedLast30Days,
          lessThanOrEqualTo(detail.markedLast30Days),
        );
      }
      expect(withoutParent, ['user_sumaya']);
    },
  );

  group('getStudentProgress', () {
    test('one row per course of the tutor', () async {
      final page = ok(await repo.getStudentProgress('user_ibrahim'));

      expect(page.items.single.course.title, 'Tajweed Level 2');
      expect(page.nextCursor, isNull);
    });

    test('hifz progress has a current surah and ayah', () async {
      final page = ok(await repo.getStudentProgress('user_khadija'));
      final hifz = page.items.single;

      expect(hifz.currentSurah, inInclusiveRange(78, 114));
      expect(hifz.currentAyah, isNotNull);
      expect(hifz.attendanceRate, inInclusiveRange(0, 100));
    });

    test('unknown student is NotFound', () async {
      expect(
        err(await repo.getStudentProgress('nope')),
        isA<NotFoundFailure>(),
      );
    });
  });
}
