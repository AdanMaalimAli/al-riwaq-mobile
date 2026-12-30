import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/core/time/time_format.dart';
import 'package:al_riwaq/core/widgets/notch_tab_bar.dart';
import 'package:al_riwaq/features/home/ui/widgets/home_skeleton.dart';
import 'package:al_riwaq/features/sessions/data/mock_sessions_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/app_overrides.dart';
import '../../../helpers/golden.dart';
import '../../../helpers/pump_app.dart';

void main() {
  late MockDb db;

  setUp(() => db = MockDb.seed(now: mondayNow));

  group('loading', () {
    testWidgets('shows the skeleton, then the data', (tester) async {
      await tester.pumpFullApp(
        mockOverrides(db, latency: const Duration(milliseconds: 300)),
        settle: false,
      );

      expect(find.byType(HomeSkeleton), findsOneWidget);
      expect(find.bySemanticsLabel('Loading'), findsOneWidget);

      // Me first: the role decides which home loads. Then sessions, then
      // the rosters.
      await tester.pump(const Duration(milliseconds: 300));
      await tester.pump(const Duration(milliseconds: 1000));
      await tester.pumpAndSettle();

      expect(find.byType(HomeSkeleton), findsNothing);
      expect(find.text('Assalamu alaikum, Ustadh Ahmed'), findsOneWidget);
    });
  });

  group('data', () {
    testWidgets('header, next class, stats, schedule, quick actions', (
      tester,
    ) async {
      tester.usePhoneSize();
      await tester.pumpFullApp(mockOverrides(db));

      // Header
      expect(find.text('Monday 14 December'), findsOneWidget);
      expect(find.text('Assalamu alaikum, Ustadh Ahmed'), findsOneWidget);
      expect(find.text('AH'), findsOneWidget);
      // The seed has 2 unread notifications; the dot waits for step 11.
      expect(find.byKey(const Key('home-unread-dot')), findsNothing);

      // Next class card
      final card = find.byKey(const Key('home-next-class'));
      expect(
        find.descendant(
          of: card,
          matching: find.text('NEXT CLASS · IN 25 MIN'),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(of: card, matching: find.text('Online')),
        findsOneWidget,
      );
      // Nairobi wall-clock time (13:30Z = 4:30 PM). intl puts a narrow
      // no-break space before PM, so build the text with the same format.
      final enTime = MarkazTimeFormat(timezone: MockDb.timezone, locale: 'en');
      final range = enTime.range(
        DateTime.utc(2026, 12, 14, 13, 30),
        DateTime.utc(2026, 12, 14, 14, 15),
      );
      expect(range, '4:30\u202fPM – 5:15\u202fPM');
      expect(
        find.descendant(
          of: card,
          matching: find.textContaining('$range · 6 students'),
        ),
        findsOneWidget,
      );

      // Stats
      expect(find.text('Classes today'), findsOneWidget);
      expect(find.text('3'), findsOneWidget);
      expect(find.text('10'), findsOneWidget);
      expect(find.text('5'), findsOneWidget);

      // Today's schedule, times in Nairobi time
      await tester.scrollUntilVisible(find.text('Later'), 200);
      expect(find.text('Done'), findsOneWidget);
      expect(find.text('Next'), findsOneWidget);
      expect(find.text('6:30'), findsOneWidget);
      expect(find.text('4:30'), findsOneWidget);
      expect(find.text('6:00'), findsOneWidget);

      await tester.scrollUntilVisible(find.text('Parents'), 200);
      expect(find.text('Quick actions'), findsOneWidget);
      expect(find.text('Assess'), findsOneWidget);
      // Not built yet, so not shown.
      expect(find.text('Whiteboard'), findsNothing);
    });

    testWidgets('a live class shows LIVE NOW and Open class', (tester) async {
      const id = 'session_class_tajweed_a_20261214';
      db.sessions[id] = db.sessions[id]!.copyWith(status: ClassStatus.live);

      await tester.pumpFullApp(mockOverrides(db));

      expect(find.text('LIVE NOW'), findsOneWidget);
      expect(find.text('Open class'), findsOneWidget);
    });

    testWidgets('a tutor without a title is greeted by name', (tester) async {
      db.users[MockDb.tutorId] = db.users[MockDb.tutorId]!.copyWith(
        title: null,
      );

      await tester.pumpFullApp(mockOverrides(db));

      expect(find.text('Assalamu alaikum, Ahmed'), findsOneWidget);
      expect(find.textContaining('Ustadh'), findsNothing);
    });

    testWidgets('the greeting uses the tutor title', (tester) async {
      db.users[MockDb.tutorId] = db.users[MockDb.tutorId]!.copyWith(
        title: UserTitle.sheikh,
      );

      await tester.pumpFullApp(mockOverrides(db));

      expect(find.text('Assalamu alaikum, Sheikh Ahmed'), findsOneWidget);
    });

    testWidgets('pull to refresh reloads the data', (tester) async {
      await tester.pumpFullApp(mockOverrides(db));
      expect(find.text('LIVE NOW'), findsNothing);

      // Someone starts the class elsewhere; pull down to see it.
      const id = 'session_class_tajweed_a_20261214';
      db.sessions[id] = db.sessions[id]!.copyWith(status: ClassStatus.live);
      await tester.fling(
        find.byKey(const Key('home-content')),
        const Offset(0, 400),
        1000,
      );
      await tester.pumpAndSettle();

      expect(find.text('LIVE NOW'), findsOneWidget);
    });
  });

  group('navigation', () {
    testWidgets('Start class opens the class detail route', (tester) async {
      await tester.pumpFullApp(mockOverrides(db));

      await tester.tap(find.text('Start class'));
      await tester.pumpAndSettle();

      expect(find.widgetWithText(AppBar, 'Class'), findsOneWidget);
      expect(find.byType(NotchTabBar), findsNothing);
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.text('Assalamu alaikum, Ustadh Ahmed'), findsOneWidget);
    });

    testWidgets('Attendance opens the attendance route', (tester) async {
      await tester.pumpFullApp(mockOverrides(db));

      await tester.tap(
        find.descendant(
          of: find.byKey(const Key('home-next-class')),
          matching: find.text('Attendance'),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.widgetWithText(AppBar, 'Attendance'), findsOneWidget);
    });

    testWidgets('See all opens the Schedule tab', (tester) async {
      await tester.pumpFullApp(mockOverrides(db));

      await tester.scrollUntilVisible(find.text('See all'), 200);
      await tester.ensureVisible(find.text('See all'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('See all'));
      await tester.pumpAndSettle();

      expect(find.text('Today · Monday 14 Dec'), findsOneWidget);
    });
  });

  group('empty', () {
    testWidgets('a day without classes says so', (tester) async {
      await tester.pumpFullApp(
        // Two weeks on: only last, this and next week are seeded.
        mockOverrides(db, now: DateTime.utc(2026, 12, 28, 13)),
      );

      expect(find.text('No classes today'), findsOneWidget);
      expect(find.byKey(const Key('home-next-class')), findsNothing);
      expect(find.text("Today's schedule"), findsNothing);
    });
  });

  group('error', () {
    testWidgets('shows the error with retry, and retry recovers', (
      tester,
    ) async {
      final sessions = _FlakySessions(db, failures: 1);
      await tester.pumpFullApp(mockOverrides(db, sessions: sessions));

      expect(
        find.text("The server couldn't complete this. Try again shortly."),
        findsOneWidget,
      );
      expect(find.text('Try again'), findsOneWidget);

      await tester.tap(find.text('Try again'));
      await tester.pumpAndSettle();

      expect(find.text('Assalamu alaikum, Ustadh Ahmed'), findsOneWidget);
      expect(sessions.calls, 2);
    });
  });

  group('Arabic', () {
    testWidgets('translates Home, layout stays left to right', (tester) async {
      tester.usePhoneSize();
      await tester.pumpFullApp(mockOverrides(db), locale: ar);

      expect(
        directionOf(tester, find.byKey(const Key('home-next-class'))),
        TextDirection.ltr,
      );
      // Translated text is isolated right to left (bidi.dart).
      expect(findText('السلام عليكم، الأستاذ Ahmed'), findsOneWidget);
      expect(find.textContaining('\u2067السلام عليكم،'), findsOneWidget);
      expect(findText('ابدأ الحصة'), findsOneWidget);

      // Markaz on the left, bell on the right, as in English.
      final markaz = tester.getCenter(find.byKey(const Key('markaz-badge')));
      final bell = tester.getCenter(find.byKey(const Key('home-bell')));
      expect(markaz.dx, lessThan(bell.dx));
      expectNoTruncatedText(tester);

      // Times in Arabic, still Nairobi time.
      final arTime = MarkazTimeFormat(timezone: MockDb.timezone, locale: 'ar');
      final tajweedStart = DateTime.utc(2026, 12, 14, 13, 30);
      await tester.scrollUntilVisible(findText('جدول اليوم'), 200);
      await tester.scrollUntilVisible(
        find.text(arTime.hourMinute(tajweedStart)),
        200,
      );
      expect(findText('التالية'), findsOneWidget);
    });
  });

  group('golden', () {
    testWidgets('data state, English', (tester) async {
      tester.usePhoneSize();
      await tester.pumpFullApp(mockOverrides(db));

      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile(golden('home_data_en')),
      );
    });

    testWidgets('data state, Arabic', (tester) async {
      tester.usePhoneSize();
      await tester.pumpFullApp(mockOverrides(db), locale: ar);

      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile(golden('home_data_ar')),
      );
    });
  });
}

/// Fails the first [failures] calls with a 500, then behaves normally.
class _FlakySessions extends MockSessionsRepository {
  new(super.db, {required this.failures}) : super(latency: Duration.zero);

  int failures;
  int calls = 0;

  @override
  Future<Result<ClassSessionPage>> listSessions({
    required DateTime from,
    required DateTime to,
    String? classGroupId,
    List<ClassStatus>? status,
    String? cursor,
    int limit = 20,
  }) {
    calls++;
    if (failures > 0) {
      failures--;
      return Future.syncValue(
        const Err(ServerFailure(code: 'INTERNAL', statusCode: 500)),
      );
    }
    return super.listSessions(
      from: from,
      to: to,
      classGroupId: classGroupId,
      status: status,
      cursor: cursor,
      limit: limit,
    );
  }
}
