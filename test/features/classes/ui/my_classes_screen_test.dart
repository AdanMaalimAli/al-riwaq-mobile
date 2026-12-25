import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/router/app_router.dart';
import 'package:al_riwaq/features/students/ui/student_profile_screen.dart';
import 'package:al_riwaq/main.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/app_overrides.dart';
import '../../../helpers/golden.dart';
import '../../../helpers/open_route.dart';
import '../../../helpers/pump_app.dart';

void main() {
  late MockDb db;

  setUp(() => db = MockDb.seed(now: mondayNow));

  testWidgets("the tutor's classes, then one with times and students", (
    tester,
  ) async {
    await tester.openRoute(AppRoutes.myClasses, mockOverrides(db));
    expect(find.text('Hifz Juz 30 · Group A'), findsOneWidget);
    expect(find.text('Hifz Juz 30 · Group B'), findsOneWidget);
    expect(find.text('Tajweed Level 2 · Group A'), findsOneWidget);
    expect(find.text('Hifz Juz 30 · Group C'), findsNothing);

    await tester.tapKey('class-class_tajweed_a');
    // Monday, Wednesday and Friday at 16:30 for 45 minutes.
    final days = ['Monday', 'Wednesday', 'Friday'];
    final tops = [for (final d in days) tester.getTopLeft(find.text(d)).dy];
    expect(tops, [...tops]..sort());
    expect(find.textContaining('4:30'), findsNWidgets(3));
    expect(find.textContaining('5:15'), findsNWidgets(3));
    await expectLater(
      find.byType(AlRiwaqApp),
      matchesGoldenFile(golden('class_group')),
    );

    final student = db.enrollmentsOf('class_tajweed_a').first.studentId;
    await tester.tapKey('class-student-$student');
    expect(find.byType(StudentProfileScreen), findsOneWidget);
  });

  testWidgets("another tutor's class shows the error", (tester) async {
    await tester.openRoute(
      AppRoutes.classGroup('class_hifz_c'),
      mockOverrides(db),
    );
    expect(find.text('Try again'), findsOneWidget);
  });

  testWidgets('empty', (tester) async {
    db = MockDb.seed(now: mondayNow, activeMarkazId: MockDb.secondMarkazId);
    await tester.openRoute(AppRoutes.myClasses, mockOverrides(db));
    expect(find.text('No classes yet'), findsOneWidget);
  });

  testWidgets('Arabic', (tester) async {
    await tester.openRoute(
      AppRoutes.classGroup('class_tajweed_a'),
      mockOverrides(db),
      locale: ar,
    );
    expect(findText('الجدول الأسبوعي'), findsOneWidget);
    expectNoTruncatedText(tester);
  });
}
