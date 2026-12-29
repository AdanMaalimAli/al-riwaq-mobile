import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/config/layout_direction.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/widgets/error_retry_view.dart';
import 'package:al_riwaq/core/widgets/notch_tab_bar.dart';
import 'package:al_riwaq/features/schedule/ui/widgets/schedule_skeleton.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/app_overrides.dart';
import '../../../helpers/golden.dart';
import '../../../helpers/pump_app.dart';
import '../schedule_fakes.dart';

void main() {
  late MockDb db;

  setUp(() => db = MockDb.seed(now: mondayNow));

  /// The app, then the Schedule tab.
  Future<void> openSchedule(
    WidgetTester tester,
    List<Override> overrides, {
    Locale? locale,
    bool settle = true,
  }) async {
    tester.usePhoneSize();
    await tester.pumpFullApp(overrides, locale: locale);
    await tester.tap(findText(locale == ar ? 'الجدول' : 'Schedule').last);
    if (settle) await tester.pumpAndSettle();
  }

  Finder dayButton(int d) => find.byKey(Key('schedule-day-2026-12-$d'));
  Finder session(String id) => find.byKey(Key('schedule-session-$id'));
  Finder text(String t) => findText(t);
  TextStyle styleOf(WidgetTester tester, String t) =>
      tester.widget<Text>(text(t)).style!;

  const tajweedMon = 'session_class_tajweed_a_20261214';

  testWidgets('loading shows the skeleton, then the week', (tester) async {
    await openSchedule(
      tester,
      mockOverrides(db, latency: const Duration(milliseconds: 300)),
      settle: false,
    );
    await tester.pump();

    expect(find.byType(ScheduleSkeleton), findsOneWidget);
    expect(find.bySemanticsLabel('Loading schedule'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 700));
    await tester.pumpAndSettle();

    expect(find.byType(ScheduleSkeleton), findsNothing);
    expect(text('Today · Monday 14 Dec'), findsOneWidget);
  });

  group('data', () {
    testWidgets('header, week strip, day summary and session cards', (
      tester,
    ) async {
      await openSchedule(tester, mockOverrides(db));

      expect(text('December 2026'), findsOneWidget);
      // Tutors can't add classes; today is shown, so no Today shortcut.
      expect(find.byKey(const Key('schedule-add')), findsNothing);
      expect(find.byKey(const Key('schedule-today')), findsNothing);

      for (var d = 14; d <= 20; d++) {
        expect(dayButton(d), findsOneWidget);
        // Friday's only class is cancelled: no dot.
        expect(
          find.byKey(Key('schedule-dot-2026-12-$d')),
          d == 18 ? findsNothing : findsOneWidget,
        );
      }
      expect(text('Mon'), findsOneWidget);
      expect(text('Sun'), findsOneWidget);

      expect(text('Today · Monday 14 Dec'), findsOneWidget);
      expect(text('3 classes · 2h 30m'), findsOneWidget);

      // Time column in Nairobi time.
      expect(text('6:30'), findsOneWidget);
      expect(text('4:30'), findsOneWidget);
      expect(text('6:00'), findsOneWidget);
      expect(text('Online · 45 min · 6 students'), findsOneWidget);

      // Done: grey, but only a cancelled class is struck through.
      final done = styleOf(tester, 'Hifz Juz 30 · Group A');
      expect(done.color, AppColors.textSecondary);
      expect(done.decoration, isNull);
      // Next: 2px emerald border and a countdown pill.
      expect(
        find.descendant(of: session(tajweedMon), matching: text('IN 25 MIN')),
        findsOneWidget,
      );
      final card = tester.widget<Card>(
        find.ancestor(of: session(tajweedMon), matching: find.byType(Card)),
      );
      final side = (card.shape! as RoundedRectangleBorder).side;
      expect(side.width, 2);
      expect(styleOf(tester, 'Tajweed Level 2 · Group A').decoration, isNull);
    });

    testWidgets('tapping a card opens the class', (tester) async {
      await openSchedule(tester, mockOverrides(db));

      await tester.tap(session(tajweedMon));
      await tester.pumpAndSettle();

      expect(find.widgetWithText(AppBar, 'Class'), findsOneWidget);
      expect(find.byType(NotchTabBar), findsNothing);
    });

    testWidgets('owners get the + button', (tester) async {
      db.membership = db.membership.copyWith(role: MemberRole.owner);
      await openSchedule(tester, mockOverrides(db));

      await tester.tap(find.byKey(const Key('schedule-add')));
      await tester.pumpAndSettle();

      expect(find.widgetWithText(AppBar, 'Add class'), findsOneWidget);
    });

    testWidgets('pull to refresh reloads the week', (tester) async {
      await openSchedule(tester, mockOverrides(db));
      expect(text('Live'), findsNothing);

      db.sessions[tajweedMon] = db.sessions[tajweedMon]!.copyWith(
        status: ClassStatus.live,
      );
      await tester.fling(
        find.byKey(const Key('schedule-content')),
        const Offset(0, 400),
        1000,
      );
      await tester.pumpAndSettle();

      expect(text('Live'), findsOneWidget);
    });
  });

  group('seeded states', () {
    testWidgets('a cancelled class is grey, struck through and labelled', (
      tester,
    ) async {
      await openSchedule(tester, mockOverrides(db));
      await tester.tap(dayButton(18));
      await tester.pumpAndSettle();

      expect(text('Cancelled'), findsOneWidget);
      expect(
        styleOf(tester, 'Tajweed Level 2 · Group A').decoration,
        TextDecoration.lineThrough,
      );
      expect(find.byKey(const Key('schedule-day-summary')), findsNothing);
    });

    testWidgets('a substitution shows the other class', (tester) async {
      await openSchedule(tester, mockOverrides(db));
      await tester.tap(dayButton(17));
      await tester.pumpAndSettle();

      expect(text('Hifz Juz 30 · Group C'), findsOneWidget);
      expect(text('3 classes · 2h 45m'), findsOneWidget);
    });

    testWidgets('last week is all done', (tester) async {
      await openSchedule(tester, mockOverrides(db));
      await tester.tap(find.byKey(const Key('schedule-previous-week')));
      await tester.pumpAndSettle();

      expect(text('Monday 7 Dec'), findsOneWidget);
      for (final name in [
        'Hifz Juz 30 · Group A',
        'Tajweed Level 2 · Group A',
        'Hifz Juz 30 · Group B',
      ]) {
        expect(styleOf(tester, name).color, AppColors.textSecondary);
      }
    });
  });

  group('day selection', () {
    testWidgets('tapping a day shows it; Today comes back', (tester) async {
      await openSchedule(tester, mockOverrides(db));

      await tester.tap(dayButton(16));
      await tester.pumpAndSettle();

      expect(text('Wednesday 16 Dec'), findsOneWidget);
      expect(text('2 classes · 1h 30m'), findsOneWidget);
      expect(session('session_class_tajweed_a_20261216'), findsOneWidget);
      expect(session(tajweedMon), findsNothing);
      // Countdown only on the real next session (Monday).
      expect(find.byKey(const Key('schedule-next-pill')), findsNothing);

      await tester.tap(find.byKey(const Key('schedule-today')));
      await tester.pumpAndSettle();

      expect(text('Today · Monday 14 Dec'), findsOneWidget);
      expect(find.byKey(const Key('schedule-today')), findsNothing);
    });

    testWidgets('arrows move between weeks; an empty day says so', (
      tester,
    ) async {
      await openSchedule(tester, mockOverrides(db));

      final nextWeek = find.byKey(const Key('schedule-next-week'));
      await tester.tap(nextWeek);
      await tester.pumpAndSettle();

      expect(text('Monday 21 Dec'), findsOneWidget);
      expect(text('3 classes · 2h 30m'), findsOneWidget);

      // Two weeks on is not seeded.
      await tester.tap(nextWeek);
      await tester.pumpAndSettle();

      expect(text('Monday 28 Dec'), findsOneWidget);
      expect(text('No classes on this day'), findsOneWidget);
      expect(find.byKey(const Key('schedule-day-summary')), findsNothing);
      expect(find.byKey(const Key('schedule-dot-2026-12-28')), findsNothing);

      final previousWeek = find.byKey(const Key('schedule-previous-week'));
      await tester.tap(previousWeek);
      await tester.pumpAndSettle();
      await tester.tap(previousWeek);
      await tester.pumpAndSettle();

      expect(text('Today · Monday 14 Dec'), findsOneWidget);
    });

    testWidgets('swiping the strip left shows the next week', (tester) async {
      await openSchedule(tester, mockOverrides(db));

      await tester.fling(
        find.byKey(const Key('schedule-week-strip')),
        const Offset(-300, 0),
        1000,
      );
      await tester.pumpAndSettle();

      expect(text('Monday 21 Dec'), findsOneWidget);
    });
  });

  testWidgets('error shows retry, and retry recovers', (tester) async {
    final repo = FakeSessions(db);
    tester.usePhoneSize();
    await tester.pumpFullApp(mockOverrides(db, sessions: repo));
    // Home has loaded; Schedule's request is the one that fails.
    repo.failures = 1;
    await tester.tap(text('Schedule').last);
    await tester.pumpAndSettle();

    expect(find.byType(ErrorRetryView), findsOneWidget);
    expect(
      text("The server couldn't complete this. Try again shortly."),
      findsOneWidget,
    );

    await tester.tap(text('Try again'));
    await tester.pumpAndSettle();

    expect(find.byType(ErrorRetryView), findsNothing);
    expect(text('Today · Monday 14 Dec'), findsOneWidget);
  });

  group('Arabic', () {
    testWidgets('week strip and arrows keep the English layout', (
      tester,
    ) async {
      await openSchedule(tester, mockOverrides(db), locale: ar);

      expect(text('اليوم · الاثنين 14 ديسمبر'), findsOneWidget);
      expect(text('3 حصص · 2 س 30 د'), findsOneWidget);
      // Joined parts are isolated as one line, each part on its own.
      expect(
        find.text('\u2067\u20673 حصص\u2069 · \u20672 س 30 د\u2069\u2069'),
        findsOneWidget,
      );

      double x(Finder f) => tester.getCenter(f).dx;
      // Monday on the left, Sunday on the right.
      expect(x(dayButton(14)), lessThan(x(dayButton(20))));
      final prev = find.byKey(const Key('schedule-previous-week'));
      final next = find.byKey(const Key('schedule-next-week'));
      expect(x(prev), lessThan(x(next)));
      expect(Directionality.of(tester.element(prev)), TextDirection.ltr);
      expectNoTruncatedText(tester);
    });

    testWidgets('swiping left shows the next week', (tester) async {
      await openSchedule(tester, mockOverrides(db), locale: ar);

      await tester.fling(
        find.byKey(const Key('schedule-week-strip')),
        const Offset(-300, 0),
        1000,
      );
      await tester.pumpAndSettle();

      expect(text('الاثنين 21 ديسمبر'), findsOneWidget);
    });

    testWidgets('with mirrorLayoutForRtl on, week strip and arrows mirror', (
      tester,
    ) async {
      await openSchedule(tester, [
        ...mockOverrides(db),
        mirrorLayoutForRtlProvider.overrideWithValue(true),
      ], locale: ar);

      expect(text('اليوم · الاثنين 14 ديسمبر'), findsOneWidget);
      expect(text('3 حصص · 2 س 30 د'), findsOneWidget);

      double x(Finder f) => tester.getCenter(f).dx;
      // Monday on the right, Sunday on the left.
      expect(x(dayButton(14)), greaterThan(x(dayButton(20))));
      // "Previous week" on the right, pointing right.
      final prev = find.byKey(const Key('schedule-previous-week'));
      final next = find.byKey(const Key('schedule-next-week'));
      expect(x(prev), greaterThan(x(next)));
      expect(Directionality.of(tester.element(prev)), TextDirection.rtl);
      // Swiping right is forward in a mirrored layout.
      await tester.fling(
        find.byKey(const Key('schedule-week-strip')),
        const Offset(300, 0),
        1000,
      );
      await tester.pumpAndSettle();
      expect(text('الاثنين 21 ديسمبر'), findsOneWidget);
    });
  });

  group('golden', () {
    testWidgets('data state, English', (tester) async {
      await openSchedule(tester, mockOverrides(db));

      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile(golden('schedule_data_en')),
      );
    });

    testWidgets('data state, Arabic', (tester) async {
      await openSchedule(tester, mockOverrides(db), locale: ar);

      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile(golden('schedule_data_ar')),
      );
    });
  });
}
