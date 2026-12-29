import 'package:al_riwaq/core/data/failure.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/widgets/error_retry_view.dart';
import 'package:al_riwaq/core/widgets/notch_tab_bar.dart';
import 'package:al_riwaq/features/students/providers/students_notifier.dart';
import 'package:al_riwaq/features/students/ui/student_profile_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/app_overrides.dart';
import '../../../helpers/golden.dart';
import '../../../helpers/pump_app.dart';
import '../students_fakes.dart';

const _serverError = ServerFailure(code: 'INTERNAL', statusCode: 500);

void main() {
  late MockDb db;

  setUp(() => db = MockDb.seed(now: mondayNow));

  /// The app, then the Students tab.
  Future<void> openStudents(
    WidgetTester tester, {
    FakeStudents? students,
    Locale? locale,
    bool settle = true,
  }) async {
    tester.usePhoneSize();
    await tester.pumpFullApp(
      mockOverrides(db, students: students),
      locale: locale,
    );
    await tester.tap(
      find.descendant(
        of: find.byType(NotchTabBar),
        matching: findText(locale == ar ? 'الطلاب' : 'Students'),
      ),
    );
    if (settle) await tester.pumpAndSettle();
  }

  Finder student(String id) => find.byKey(Key('student-user_$id'));
  Finder inStudent(String id, String text) =>
      find.descendant(of: student(id), matching: findText(text));

  Future<void> search(WidgetTester tester, String text) async {
    await tester.enterText(find.byKey(const Key('students-search')), text);
    await tester.pump(StudentsFilterNotifier.debounce);
    await tester.pumpAndSettle();
  }

  testWidgets('loading shows the skeleton, then rows and count', (
    tester,
  ) async {
    await openStudents(
      tester,
      students: FakeStudents(db, latency: const Duration(milliseconds: 300)),
      settle: false,
    );
    await tester.pump();
    expect(find.byKey(const Key('students-skeleton')), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('students-skeleton')), findsNothing);
    expect(findText('10 students'), findsOneWidget);
    expect(inStudent('abdirahman', 'Abdirahman Said'), findsOneWidget);
    expect(inStudent('abdirahman', 'AS'), findsOneWidget);
    expect(inStudent('abdirahman', 'Hifz Juz 30 · Group A'), findsOneWidget);
    expect(inStudent('abdirahman', 'Juz 30 · 40%'), findsOneWidget);
    // Tajweed only: no juz.
    expect(inStudent('hafsa', '80% complete'), findsOneWidget);
  });

  testWidgets('no students shows the empty state', (tester) async {
    await openStudents(tester, students: FakeStudents(db, empty: true));

    expect(
      findText('Students in your classes will appear here'),
      findsOneWidget,
    );
  });

  testWidgets('error, then retry loads the list', (tester) async {
    final students = FakeStudents(db);
    await openStudents(tester, students: students..failure = null);
    students.failure = _serverError;
    await tester.fling(
      find.byKey(const Key('students-content')),
      const Offset(0, 400),
      1000,
    );
    await tester.pumpAndSettle();
    expect(find.byType(ErrorRetryView), findsOneWidget);

    students.failure = null;
    await tester.tap(findText('Try again'));
    await tester.pumpAndSettle();
    expect(find.byType(ErrorRetryView), findsNothing);
    expect(student('abdirahman'), findsOneWidget);
  });

  testWidgets('pull to refresh reloads', (tester) async {
    final students = FakeStudents(db);
    await openStudents(tester, students: students);
    final before = students.calls.length;

    await tester.fling(
      find.byKey(const Key('students-content')),
      const Offset(0, 400),
      1000,
    );
    await tester.pumpAndSettle();

    expect(students.calls, hasLength(before + 1));
    expect(student('abdirahman'), findsOneWidget);
  });

  testWidgets('search asks once after typing stops; clear resets', (
    tester,
  ) async {
    final students = FakeStudents(db);
    await openStudents(tester, students: students);
    students.calls.clear();

    final field = find.byKey(const Key('students-search'));
    await tester.enterText(field, 'mar');
    await tester.pump(const Duration(milliseconds: 100));
    await search(tester, 'maryam');

    expect(students.calls.map((c) => c.q), ['maryam']);
    expect(findText('1 student'), findsOneWidget);
    expect(student('maryam'), findsOneWidget);
    expect(student('yusuf'), findsNothing);

    await search(tester, 'nobody');
    expect(findText('No students match'), findsOneWidget);

    await tester.tap(find.byKey(const Key('students-search-clear')));
    await tester.pumpAndSettle();
    expect(findText('10 students'), findsOneWidget);
  });

  testWidgets('course chip filters and shows that class', (tester) async {
    Future<void> tapChip(String id) async {
      final chip = find.byKey(Key('students-course-$id'));
      await tester.ensureVisible(chip);
      await tester.pumpAndSettle();
      await tester.tap(chip);
    }

    await openStudents(tester);
    await tapChip('course_tajweed2');
    await tester.pumpAndSettle();

    expect(findText('6 students'), findsOneWidget);
    expect(student('bilal'), findsNothing);
    // Maryam is in Hifz too; the row follows the filter.
    expect(inStudent('maryam', 'Tajweed Level 2 · Group A'), findsOneWidget);
    expect(inStudent('maryam', '75% complete'), findsOneWidget);

    await tapChip('all');
    await tester.pumpAndSettle();
    expect(findText('10 students'), findsOneWidget);
  });

  testWidgets('scrolling loads the next pages, with retry on failure', (
    tester,
  ) async {
    final students = FakeStudents(db, pageSize: 7);
    // The next page fails from the moment it is asked for.
    await openStudents(tester, students: students, settle: false);
    await tester.pump();
    students.failure = _serverError;
    await tester.pumpAndSettle();
    expect(findText('10 students'), findsOneWidget);

    final retry = find.byKey(const Key('load-more-retry'));
    await tester.scrollUntilVisible(
      retry,
      200,
      scrollable: find
          .descendant(
            of: find.byKey(const Key('students-content')),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    await tester.pumpAndSettle();

    students.failure = null;
    await tester.tap(retry);
    await tester.pumpAndSettle();
    await tester.drag(
      find.byKey(const Key('students-content')),
      const Offset(0, -1000),
    );
    await tester.pumpAndSettle();

    expect(student('yusuf'), findsOneWidget);
    expect(inStudent('yusuf', 'Juz 29 · 64%'), findsOneWidget);
    expect(students.calls.last.cursor, '7');
  });

  testWidgets('tapping a row opens the profile', (tester) async {
    await openStudents(tester);
    await tester.tap(student('aisha'));
    await tester.pumpAndSettle();

    expect(find.byType(StudentProfileScreen), findsOneWidget);
    expect(find.byType(NotchTabBar), findsNothing);
    expect(findText('Aisha Mohamed'), findsOneWidget);
  });

  testWidgets('Arabic: translated, nothing cut off', (tester) async {
    await openStudents(tester, locale: ar);

    expect(findText('طلابي'), findsOneWidget);
    expect(findText('الكل'), findsOneWidget);
    expect(inStudent('abdirahman', 'الجزء 30 · 40%'), findsOneWidget);
    expect(directionOf(tester, student('abdirahman')), TextDirection.ltr);
    expectNoTruncatedText(tester);
  });

  testWidgets('golden, English', (tester) async {
    await openStudents(tester);
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile(golden('students_list_en')),
    );
  });
}
