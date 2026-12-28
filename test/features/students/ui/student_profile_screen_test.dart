import 'package:al_riwaq/core/data/failure.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/platform/open_url.dart';
import 'package:al_riwaq/core/router/app_router.dart';
import 'package:al_riwaq/core/widgets/error_retry_view.dart';
import 'package:al_riwaq/features/chats/ui/conversation_screen.dart';
import 'package:al_riwaq/features/students/ui/student_assessments_screen.dart';
import 'package:al_riwaq/features/students/ui/widgets/assessments_card.dart';
import 'package:al_riwaq/main.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/app_overrides.dart';
import '../../../helpers/golden.dart';
import '../../../helpers/pump_app.dart';
import '../students_fakes.dart';

void main() {
  late MockDb db;
  late List<Uri> opened;
  late bool canOpen;

  setUp(() {
    db = MockDb.seed(now: mondayNow);
    opened = [];
    canOpen = true;
  });

  Future<void> openProfile(
    WidgetTester tester,
    String id, {
    FakeStudents? students,
    Locale? locale,
    bool settle = true,
    Size? size,
  }) async {
    tester.usePhoneSize();
    if (size != null) tester.view.physicalSize = size;
    await tester.pumpFullApp([
      ...mockOverrides(db, students: students),
      openUrlProvider.overrideWithValue((uri) async {
        opened.add(uri);
        return canOpen;
      }),
    ], locale: locale);
    ProviderScope.containerOf(tester.element(find.byType(AlRiwaqApp)))
        .read(routerProvider)
        .push<void>(AppRoutes.studentProfile(id))
        .ignore();
    if (settle) await tester.pumpAndSettle();
  }

  // Tall enough to build the whole profile at once.
  const tall = Size(390, 1600);

  testWidgets('shows classes, progress, attendance, assessments, parent', (
    tester,
  ) async {
    await openProfile(tester, 'user_yusuf', size: tall);

    expect(findText('Yusuf Ali'), findsOneWidget);
    expect(findText('Hifz Juz 30 · Group A · Joined Mar 2026'), findsOneWidget);
    expect(
      findText('Tajweed Level 2 · Group A · Joined Mar 2026'),
      findsOneWidget,
    );
    expect(findText('Al-Muddaththir, ayah 20'), findsOneWidget);
    expect(findText('Juz completed'), findsOneWidget);
    expect(findText('64%'), findsOneWidget);
    final bars = tester.widgetList<LinearProgressIndicator>(
      find.byType(LinearProgressIndicator),
    );
    expect(bars.map((b) => b.value), [0.64, 0.6, 0.89]);

    final marks = [
      for (final rows in db.attendance.values) ?rows['user_yusuf']?.status.name,
    ];
    final attended = marks.where((m) => m == 'present' || m == 'late').length;
    expect(findText('$attended of ${marks.length} attended'), findsOneWidget);
    expect(
      findText('${(attended * 100 / marks.length).round()}%'),
      findsOneWidget,
    );

    // The 3 latest of 4, newest first.
    final card = tester.widget<AssessmentsCard>(find.byType(AssessmentsCard));
    expect(card.assessments.map((a) => a.title), [
      'An-Naba revision',
      'Izhar halqi',
      'Al-Mulk',
    ]);
    expect(findText('12 Dec 2026'), findsOneWidget);
    expect(findText('Excellent'), findsOneWidget);
    expect(findText('Good'), findsNWidgets(2));

    expect(findText('Ali Hassan'), findsOneWidget);
    expect(findText('Father'), findsOneWidget);
  });

  testWidgets('See all lists every assessment', (tester) async {
    await openProfile(tester, 'user_yusuf', size: tall);
    await tester.tap(find.byKey(const Key('student-see-all')));
    await tester.pumpAndSettle();

    expect(find.byType(StudentAssessmentsScreen), findsOneWidget);
    expect(findText('Idgham'), findsOneWidget);
  });

  testWidgets('Call parent opens the dialer; failure shows a message', (
    tester,
  ) async {
    await openProfile(tester, 'user_yusuf');
    await tester.tap(find.byKey(const Key('student-call-parent')));
    await tester.pumpAndSettle();
    expect(opened.single.toString(), 'tel:+254711200010');
    expect(find.byType(SnackBar), findsNothing);

    canOpen = false;
    await tester.tap(find.byKey(const Key('student-call-parent')));
    await tester.pumpAndSettle();
    expect(findText("Couldn't open the phone app."), findsOneWidget);
  });

  testWidgets('Message parent opens the chat with that parent', (tester) async {
    await openProfile(tester, 'user_yusuf');
    await tester.tap(find.byKey(const Key('student-message-parent')));
    await tester.pumpAndSettle();
    expect(find.byType(ConversationScreen), findsOneWidget);
    expect(findText('Ali Hassan'), findsOneWidget);
  });

  testWidgets('no parent: no contact buttons', (tester) async {
    await openProfile(tester, 'user_sumaya', size: tall);

    expect(findText('No parent linked'), findsOneWidget);
    expect(find.byKey(const Key('student-message-parent')), findsNothing);
    expect(find.byKey(const Key('student-call-parent')), findsNothing);
  });

  testWidgets('nothing recorded yet', (tester) async {
    db.assessments.clear();
    db.attendance.clear();
    db.progress.clear();
    await openProfile(tester, 'user_yusuf', size: tall);

    expect(findText('No progress yet'), findsOneWidget);
    expect(findText('No attendance in the last 30 days'), findsOneWidget);
    expect(findText('No assessments yet'), findsOneWidget);
    expect(find.byKey(const Key('student-see-all')), findsNothing);
  });

  testWidgets('loading, error, then retry', (tester) async {
    final students = FakeStudents(
      db,
      latency: const Duration(milliseconds: 300),
    );
    await openProfile(tester, 'user_yusuf', students: students, settle: false);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));
    expect(find.byKey(const Key('student-skeleton')), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    expect(findText('Yusuf Ali'), findsOneWidget);

    students.failure = const ServerFailure(code: 'INTERNAL', statusCode: 500);
    await tester.fling(
      find.byKey(const Key('student-content')),
      const Offset(0, 400),
      1000,
    );
    await tester.pumpAndSettle();
    expect(find.byType(ErrorRetryView), findsOneWidget);

    students.failure = null;
    await tester.tap(findText('Try again'));
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    expect(findText('Yusuf Ali'), findsOneWidget);
  });

  testWidgets('a student outside my classes is not found', (tester) async {
    await openProfile(tester, 'user_ali_hassan');
    expect(find.byType(ErrorRetryView), findsOneWidget);
  });

  testWidgets('Arabic: translated, nothing cut off', (tester) async {
    await openProfile(tester, 'user_yusuf', locale: ar, size: tall);

    expect(findText('مراسلة ولي الأمر'), findsOneWidget);
    expect(findText('المدثر، الآية 20'), findsOneWidget);
    expect(findText('الأب'), findsOneWidget);
    expect(tester.takeException(), isNull);
    expectNoTruncatedText(tester);
  });

  testWidgets('golden, English', (tester) async {
    await openProfile(tester, 'user_yusuf', size: const Size(390, 1100));
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile(golden('student_profile_en')),
    );
  });
}
