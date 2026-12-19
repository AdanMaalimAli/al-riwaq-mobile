import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/classes/data/mock_classes_repository.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/mock_data.dart';

void main() {
  late MockClassesRepository repo;

  setUp(() => repo = MockClassesRepository(seededDb(), latency: Duration.zero));

  group('listClasses', () {
    test("returns the tutor's 3 class groups, by course then name", () async {
      final page = ok(await repo.listClasses(mine: true));

      // Short group names; Omar's Group C is not Ahmed's.
      expect(page.items.map((c) => (c.course.title, c.name)), [
        ('Hifz Juz 30', 'Group A'),
        ('Hifz Juz 30', 'Group B'),
        ('Tajweed Level 2', 'Group A'),
      ]);
      expect(page.nextCursor, isNull);
      expect(page.items.map((c) => c.studentCount), [4, 4, 6]);
    });

    test('filters on active', () async {
      expect(ok(await repo.listClasses(active: false)).items, isEmpty);
      expect(ok(await repo.listClasses(active: true)).items, hasLength(3));
    });

    test('paginates', () async {
      final first = ok(await repo.listClasses(limit: 2));
      expect(first.items, hasLength(2));
      final rest = ok(
        await repo.listClasses(cursor: first.nextCursor, limit: 2),
      );
      expect(rest.items, hasLength(1));
      expect(rest.nextCursor, isNull);
    });

    test('rejects an invalid limit', () async {
      expect(
        err(await repo.listClasses(limit: 0)),
        isServerFailure('VALIDATION_FAILED'),
      );
    });
  });

  group('getClass', () {
    test('includes weekly schedule and enrolled students', () async {
      final detail = ok(await repo.getClass('class_tajweed_a'));

      expect(detail.course.title, 'Tajweed Level 2');
      expect(detail.tutor.firstName, 'Ahmed');
      expect(detail.scheduleRules.map((r) => r.weekday), [1, 3, 5]);
      expect(detail.scheduleRules.first.startTime, '16:30');
      expect(detail.enrollments, hasLength(6));
      expect(detail.studentCount, detail.enrollments.length);
    });

    test('unknown id is NotFound', () async {
      expect(err(await repo.getClass('nope')), isA<NotFoundFailure>());
    });
  });
}
