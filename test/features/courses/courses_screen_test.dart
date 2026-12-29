import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/core/router/app_router.dart';
import 'package:al_riwaq/features/courses/data/courses_repository.dart';
import 'package:al_riwaq/features/courses/data/mock_courses_repository.dart';
import 'package:al_riwaq/features/courses/ui/course_form_screen.dart';
import 'package:al_riwaq/features/courses/ui/courses_screen.dart';
import 'package:al_riwaq/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/app_overrides.dart';
import '../../helpers/golden.dart';
import '../../helpers/mock_data.dart';
import '../../helpers/open_route.dart';
import '../../helpers/pump_app.dart';

const tajweed = 'course_tajweed2';

void main() {
  late MockDb db;
  late _Courses courses;

  setUp(() {
    db = MockDb.seed(now: mondayNow);
    db.membership = db.membership.copyWith(role: MemberRole.owner);
    courses = _Courses(db);
  });

  Finder key(String k) => find.byKey(Key(k));
  bool enabled(WidgetTester tester, String k) =>
      tester
          .widget<ButtonStyleButton>(
            find.descendant(
              of: key(k),
              matching: find.bySubtype<ButtonStyleButton>(),
              matchRoot: true,
            ),
          )
          .onPressed !=
      null;

  Future<void> open(WidgetTester tester, String route, {Locale? locale}) =>
      tester.openRoute(
        route,
        mockOverrides(db, courses: courses),
        locale: locale,
      );

  Future<void> tap(WidgetTester tester, String k) async {
    await tester.ensureVisible(key(k));
    await tester.pumpAndSettle();
    await tester.tapKey(k);
  }

  Future<void> type(WidgetTester tester, String k, String text) async {
    await tester.enterText(key(k), text);
    await tester.pumpAndSettle();
  }

  testWidgets('an owner creates a course, once even when retried', (
    tester,
  ) async {
    await open(tester, AppRoutes.courses);
    expect(find.text('Hifz Juz 30'), findsOneWidget);
    expect(find.text('Tajweed · Level 2'), findsOneWidget);

    await tap(tester, 'course-add');
    await type(tester, 'course-title', ' Arabic for beginners ');
    expect(enabled(tester, 'course-save'), isFalse, reason: 'No subject yet');
    await tap(tester, 'course-category-arabic');
    await type(tester, 'course-capacity', '0');
    expect(find.text('Enter a number from 1 to 1000.'), findsOneWidget);
    expect(enabled(tester, 'course-save'), isFalse);
    await type(tester, 'course-capacity', '15');

    courses.failure = const NetworkFailure();
    await tap(tester, 'course-save');
    expect(find.textContaining('connection'), findsOneWidget);
    courses.failure = null;
    await tap(tester, 'course-save');

    expect(find.byType(CourseFormScreen), findsNothing);
    expect(find.text('Arabic for beginners'), findsOneWidget);
    expect(courses.keys, hasLength(2));
    expect(courses.keys.toSet(), hasLength(1));
    final made = db.courseDetails.values.last;
    expect(made.capacity, 15);
    expect(made.level, isNull);
  });

  testWidgets('editing sends what changed and clears what was emptied', (
    tester,
  ) async {
    await open(tester, AppRoutes.courses);
    await tap(tester, 'course-$tajweed');
    expect(enabled(tester, 'course-save'), isFalse);
    await type(tester, 'course-title', 'Tajweed Two');
    await type(tester, 'course-level', '');
    expect(enabled(tester, 'course-archive'), isFalse);
    await tap(tester, 'course-save');

    final (body, clear) = courses.updates.single;
    expect(body, CourseUpdate(title: 'Tajweed Two'));
    expect(clear, {CourseField.level});
    expect(find.text('Tajweed Two'), findsOneWidget);
    expect(find.text('Tajweed'), findsOneWidget);
    // Its classes show the new name.
    expect(
      db.classGroups.values.where((g) => g.course.title == 'Tajweed Two'),
      hasLength(1),
    );
  });

  testWidgets('archiving asks first; an archived course can come back', (
    tester,
  ) async {
    await open(tester, AppRoutes.courses);
    await tap(tester, 'courses-archived');
    expect(find.text('No archived courses'), findsOneWidget);
    await tap(tester, 'courses-active');

    await tap(tester, 'course-$tajweed');
    await tap(tester, 'course-archive');
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(db.courseDetails[tajweed]!.active, isTrue);
    await tap(tester, 'course-archive');
    await tap(tester, 'course-archive-confirm');
    expect(find.byType(CoursesScreen), findsOneWidget);
    expect(key('course-$tajweed'), findsNothing);

    await tap(tester, 'courses-archived');
    await tap(tester, 'course-$tajweed');
    await tap(tester, 'course-archive');
    expect(db.courseDetails[tajweed]!.active, isTrue);
  });

  testWidgets('says when the plan has no room for another', (tester) async {
    for (var i = db.courses.length; i < MockDb.maxCourses; i++) {
      final id = 'course_$i';
      db.saveCourse(db.courseDetails[tajweed]!.copyWith(id: id, title: id));
    }
    await open(tester, AppRoutes.newCourse);
    await type(tester, 'course-title', 'One more');
    await tap(tester, 'course-category-fiqh');
    await tap(tester, 'course-save');
    expect(find.textContaining('Your plan has no room'), findsOneWidget);
    expect(find.text('One more'), findsOneWidget);
  });

  testWidgets('leaving with changes asks first', (tester) async {
    await open(tester, AppRoutes.newCourse);
    await type(tester, 'course-title', 'Fiqh');
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text("The course hasn't been saved."), findsOneWidget);
    await tester.tapKey('discard-confirm');
    expect(find.byType(CourseFormScreen), findsNothing);
  });

  testWidgets('opens from the numbers on the home and from More', (
    tester,
  ) async {
    tester.usePhoneSize();
    await tester.pumpFullApp(mockOverrides(db));
    await tap(tester, 'owner-courses');
    expect(find.byType(CoursesScreen), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('More'));
    await tester.pumpAndSettle();
    await tap(tester, 'more-courses');
    expect(find.byType(CoursesScreen), findsOneWidget);
  });

  test('a tutor sees only their courses and changes none', () async {
    db.membership = db.membership.copyWith(role: MemberRole.tutor);
    db.saveCourse(db.courseDetails[tajweed]!.copyWith(id: 'other'));
    final page = ok(await courses.listCourses());
    expect(page.items.map((c) => c.id), ['course_hifz30', tajweed]);
    expect(
      await courses.updateCourse(tajweed, CourseUpdate(active: false)),
      isA<Err<CourseDetail>>().having(
        (e) => e.failure,
        'failure',
        isA<ForbiddenFailure>(),
      ),
    );
  });

  for (final locale in [en, ar]) {
    testWidgets('looks right in ${locale.languageCode}', (tester) async {
      await open(tester, AppRoutes.courses, locale: locale);
      expectNoTruncatedText(tester);
      await expectLater(
        find.byType(AlRiwaqApp),
        matchesGoldenFile(golden('courses_${locale.languageCode}')),
      );
      await tap(tester, 'course-$tajweed');
      expectNoTruncatedText(tester);
      await expectLater(
        find.byType(AlRiwaqApp),
        matchesGoldenFile(golden('course_form_${locale.languageCode}')),
      );
    });
  }
}

class _Courses extends MockCoursesRepository {
  new(super.db) : super(latency: Duration.zero);

  Failure? failure;
  final keys = <String>[];
  final updates = <(CourseUpdate, Set<CourseField>)>[];

  @override
  Future<Result<CourseDetail>> createCourse(
    CourseCreate body, {
    required String idempotencyKey,
  }) async {
    keys.add(idempotencyKey);
    if (failure case final failure?) return Err(failure);
    return await super.createCourse(body, idempotencyKey: idempotencyKey);
  }

  @override
  Future<Result<CourseDetail>> updateCourse(
    String courseId,
    CourseUpdate body, {
    Set<CourseField> clear = const {},
  }) async {
    updates.add((body, clear));
    return await super.updateCourse(courseId, body, clear: clear);
  }
}
