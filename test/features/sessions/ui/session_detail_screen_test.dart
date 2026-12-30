import 'dart:async';

import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/core/platform/open_url.dart';
import 'package:al_riwaq/core/router/app_router.dart';
import 'package:al_riwaq/features/assessments/ui/assessment_form_screen.dart';
import 'package:al_riwaq/features/attendance/ui/attendance_screen.dart';
import 'package:al_riwaq/main.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/app_overrides.dart';
import '../../../helpers/golden.dart';
import '../../../helpers/pump_app.dart';
import '../session_fakes.dart';

void main() {
  /// Monday 16:20 Nairobi: Tajweed (16:30) can be started.
  final inWindow = DateTime.utc(2026, 12, 14, 13, 20);

  late List<Uri> opened;
  late bool openSucceeds;

  setUp(() {
    opened = [];
    openSucceeds = true;
  });

  List<Override> overridesFor(
    MockDb db, {
    GatedSessions? sessions,
    DateTime Function()? clock,
  }) => [
    ...mockOverrides(db, sessions: sessions, clock: clock),
    openUrlProvider.overrideWithValue((uri) async {
      opened.add(uri);
      return openSucceeds;
    }),
  ];

  /// The app, then the class screen for [id].
  Future<void> openSession(
    WidgetTester tester,
    List<Override> overrides,
    String id, {
    Locale? locale,
  }) async {
    tester.usePhoneSize();
    await tester.pumpFullApp(overrides, locale: locale);
    unawaited(
      ProviderScope.containerOf(tester.element(find.byType(AlRiwaqApp)))
          .read(routerProvider)
          .push(AppRoutes.classDetail(id)),
    );
    await tester.pumpAndSettle();
  }

  Finder key(String k) => find.byKey(Key(k));
  Finder text(String t) => findText(t);
  bool enabled(WidgetTester tester, Finder button) =>
      tester
          .widget<ButtonStyleButton>(
            find.descendant(
              of: button,
              matching: find.bySubtype<ButtonStyleButton>(),
              matchRoot: true,
            ),
          )
          .onPressed !=
      null;

  group('header', () {
    testWidgets('course · group, date, time, mode, status', (tester) async {
      await openSession(
        tester,
        overridesFor(MockDb.seed(now: mondayNow)),
        Sessions.mondayTajweed,
      );

      expect(text('Tajweed Level 2 · Group A'), findsOneWidget);
      expect(
        find.textContaining(RegExp(r'^Monday 14 Dec · 4:30\sPM – 5:15\sPM$')),
        findsOneWidget,
      );
      expect(text('Online'), findsOneWidget);
      expect(
        find.descendant(of: key('session-status'), matching: text('Scheduled')),
        findsOneWidget,
      );
      expect(key('session-cover'), findsNothing);
    });

    testWidgets('lesson plan: topic, notes and material', (tester) async {
      await openSession(
        tester,
        overridesFor(MockDb.seed(now: mondayNow)),
        Sessions.mondayTajweed,
      );

      final lesson = key('session-lesson');
      expect(
        find.descendant(of: lesson, matching: text('Izhar chart')),
        findsOneWidget,
      );
      expect(
        find.descendant(of: lesson, matching: text('PDF')),
        findsOneWidget,
      );
      expect(text('No lesson linked'), findsNothing);
    });

    testWidgets('no lesson linked', (tester) async {
      await openSession(
        tester,
        overridesFor(MockDb.seed(now: mondayNow)),
        Sessions.mondayHifzA,
      );
      expect(text('No lesson linked'), findsOneWidget);
    });

    testWidgets('students: count, then the list', (tester) async {
      await openSession(
        tester,
        overridesFor(MockDb.seed(now: mondayNow)),
        Sessions.mondayTajweed,
      );

      expect(text('6 students'), findsOneWidget);
      await tester.tap(key('session-students'));
      await tester.pumpAndSettle();
      expect(key('session-students-sheet'), findsOneWidget);
      expect(text('Yusuf Ali'), findsOneWidget);
    });
  });

  group('tools', () {
    testWidgets('Attendance and New assessment open their screens', (
      tester,
    ) async {
      await openSession(
        tester,
        overridesFor(MockDb.seed(now: mondayNow)),
        Sessions.mondayTajweed,
      );

      await tester.ensureVisible(key('session-tool-attendance'));
      await tester.pumpAndSettle();
      await tester.tap(key('session-tool-attendance'));
      await tester.pumpAndSettle();
      expect(find.byType(AttendanceScreen), findsOneWidget);

      await tester.pageBack();
      await tester.pumpAndSettle();
      await tester.tap(key('session-tool-assessment'));
      await tester.pumpAndSettle();
      final screen = tester.widget<AssessmentFormScreen>(
        find.byType(AssessmentFormScreen),
      );
      expect(screen.sessionId, Sessions.mondayTajweed);
    });

    testWidgets('a substitute is not offered New assessment', (tester) async {
      await openSession(
        tester,
        overridesFor(MockDb.seed(now: mondayNow)),
        'session_class_hifz_c_20261217',
      );

      expect(key('session-tool-attendance'), findsOneWidget);
      expect(key('session-tool-assessment'), findsNothing);
    });

    testWidgets('Whiteboard is disabled, coming soon', (tester) async {
      await openSession(
        tester,
        overridesFor(MockDb.seed(now: mondayNow)),
        Sessions.mondayTajweed,
      );

      final board = key('session-tool-whiteboard');
      expect(
        find.descendant(of: board, matching: text('Coming soon')),
        findsOneWidget,
      );
      expect(
        tester
            .widget<InkWell>(
              find.descendant(of: board, matching: find.byType(InkWell)),
            )
            .onTap,
        isNull,
      );
    });
  });

  group('scheduled', () {
    testWidgets('Start opens 15 min before, without leaving the screen', (
      tester,
    ) async {
      var now = mondayNow;
      await openSession(
        tester,
        overridesFor(MockDb.seed(now: mondayNow), clock: () => now),
        Sessions.mondayTajweed,
      );

      expect(enabled(tester, key('session-start')), isFalse);
      expect(
        find.textContaining(RegExp(r'^You can start from 4:15\sPM$')),
        findsOneWidget,
      );

      now = DateTime.utc(2026, 12, 14, 13, 15);
      await tester.pump(const Duration(minutes: 10));
      await tester.pump();

      expect(enabled(tester, key('session-start')), isTrue);
      expect(key('session-start-hint'), findsNothing);
    });

    testWidgets('Start → LIVE: timer, meeting link, End', (tester) async {
      final db = MockDb.seed(now: inWindow);
      await openSession(tester, overridesFor(db), Sessions.mondayTajweed);

      await tester.tap(key('session-start'));
      await tester.pumpAndSettle();

      expect(db.sessions[Sessions.mondayTajweed]!.status, ClassStatus.live);
      expect(
        find.descendant(of: key('session-status'), matching: text('Live')),
        findsOneWidget,
      );
      expect(text('Live · 00:00'), findsOneWidget);
      expect(enabled(tester, key('session-end')), isTrue);
      expect(key('session-start'), findsNothing);

      await tester.tap(key('session-meeting'));
      await tester.pump();
      expect(opened, [
        Uri.parse(db.sessions[Sessions.mondayTajweed]!.meetingUrl!),
      ]);
    });

    testWidgets('a refused start rolls back with a message', (tester) async {
      final db = MockDb.seed(now: inWindow);
      final repo = GatedSessions(db)
        ..hold()
        ..failure = const NetworkFailure();
      await openSession(
        tester,
        overridesFor(db, sessions: repo),
        Sessions.mondayTajweed,
      );

      await tester.tap(key('session-start'));
      await tester.pump();
      // Shown as started while the call is out.
      expect(
        find.descendant(of: key('session-status'), matching: text('Live')),
        findsOneWidget,
      );

      repo.release();
      await tester.pumpAndSettle();

      expect(
        text(
          "Couldn't start the class. "
          "Can't reach Al-Riwaq. Check your connection.",
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(of: key('session-status'), matching: text('Scheduled')),
        findsOneWidget,
      );
      expect(enabled(tester, key('session-start')), isTrue);
      expect(
        db.sessions[Sessions.mondayTajweed]!.status,
        ClassStatus.scheduled,
      );
    });

    testWidgets('Home shows the class live once started', (tester) async {
      final db = MockDb.seed(now: inWindow);
      await openSession(tester, overridesFor(db), Sessions.mondayTajweed);

      await tester.tap(key('session-start'));
      await tester.pumpAndSettle();
      await tester.pageBack();
      await tester.pumpAndSettle();

      expect(text('LIVE NOW'), findsOneWidget);
    });
  });

  group('live', () {
    Future<MockDb> openLive(WidgetTester tester, {GatedSessions? repo}) async {
      final db = repo?.db ?? MockDb.seed(now: inWindow);
      await openSession(
        tester,
        overridesFor(db, sessions: repo),
        Sessions.mondayTajweed,
      );
      await tester.tap(key('session-start'));
      await tester.pumpAndSettle();
      return db;
    }

    testWidgets('End asks first; Cancel keeps it live', (tester) async {
      final db = await openLive(tester);

      await tester.tap(key('session-end'));
      await tester.pumpAndSettle();
      expect(text('End class?'), findsOneWidget);
      await tester.tap(text('Cancel'));
      await tester.pumpAndSettle();

      expect(db.sessions[Sessions.mondayTajweed]!.status, ClassStatus.live);
      expect(key('session-end'), findsOneWidget);
    });

    testWidgets('End → DONE with a summary', (tester) async {
      final db = await openLive(tester);

      await tester.tap(key('session-end'));
      await tester.pumpAndSettle();
      await tester.tap(key('session-end-confirm'));
      await tester.pumpAndSettle();

      expect(db.sessions[Sessions.mondayTajweed]!.status, ClassStatus.done);
      expect(key('session-ended'), findsOneWidget);
      expect(enabled(tester, key('session-ended')), isFalse);
      expect(find.textContaining('Attendance not taken'), findsOneWidget);
    });

    testWidgets('a refused end stays live with a message', (tester) async {
      final repo = GatedSessions(MockDb.seed(now: inWindow));
      final db = await openLive(tester, repo: repo);
      repo.failure = const ServerFailure(code: 'INTERNAL', statusCode: 500);

      await tester.tap(key('session-end'));
      await tester.pumpAndSettle();
      await tester.tap(key('session-end-confirm'));
      await tester.pumpAndSettle();

      expect(find.textContaining("Couldn't end the class."), findsOneWidget);
      expect(key('session-end'), findsOneWidget);
      expect(db.sessions[Sessions.mondayTajweed]!.status, ClassStatus.live);
    });

    testWidgets("a link that won't open says so", (tester) async {
      openSucceeds = false;
      await openLive(tester);

      await tester.tap(key('session-meeting'));
      await tester.pumpAndSettle();
      expect(text("Couldn't open the link."), findsOneWidget);
    });

    testWidgets('in person: no meeting link', (tester) async {
      await openSession(
        tester,
        overridesFor(MockDb.seed(now: DateTime.utc(2026, 12, 15, 3, 25))),
        'session_class_hifz_a_20261215',
      );
      await tester.tap(key('session-start'));
      await tester.pumpAndSettle();

      expect(key('session-end'), findsOneWidget);
      expect(key('session-meeting'), findsNothing);
    });
  });

  testWidgets('done: Class ended with time and attendance', (tester) async {
    await openSession(
      tester,
      overridesFor(MockDb.seed(now: mondayNow)),
      Sessions.mondayHifzA,
    );

    expect(key('session-ended'), findsOneWidget);
    expect(
      find.textContaining(RegExp(r'^6:32\sAM – 7:30\sAM · 58 min · ')),
      findsOneWidget,
    );
    expect(find.textContaining('of 4 attended'), findsOneWidget);
    expect(key('session-start'), findsNothing);
  });

  testWidgets('cancelled: the reason, no button, no tools', (tester) async {
    await openSession(
      tester,
      overridesFor(MockDb.seed(now: mondayNow)),
      Sessions.fridayCancelled,
    );

    expect(text('Cancelled: Tutor travelling'), findsOneWidget);
    expect(key('session-start'), findsNothing);
    expect(key('session-tool-attendance'), findsNothing);
  });

  group('cover', () {
    testWidgets('the substitute: covering for the class tutor', (tester) async {
      await openSession(
        tester,
        overridesFor(MockDb.seed(now: mondayNow)),
        Sessions.thursdayCover,
      );

      expect(text("You're covering for Omar Farah"), findsOneWidget);
      expect(key('session-start'), findsOneWidget);
      expect(key('session-tool-attendance'), findsOneWidget);
    });

    testWidgets('the class tutor: read-only', (tester) async {
      final db = MockDb.seed(now: inWindow);
      coverBy(db, Sessions.mondayTajweed);
      await openSession(tester, overridesFor(db), Sessions.mondayTajweed);

      expect(text('Omar Farah is covering this class'), findsOneWidget);
      expect(key('session-start'), findsNothing);
      // Attendance to look at, nothing to change.
      expect(key('session-tool-attendance'), findsOneWidget);
      expect(key('session-tool-assessment'), findsNothing);
      expect(key('session-students'), findsOneWidget);
    });
  });

  testWidgets('an unknown session shows the error', (tester) async {
    await openSession(
      tester,
      overridesFor(MockDb.seed(now: mondayNow)),
      'nope',
    );
    expect(text('Try again'), findsOneWidget);
  });

  testWidgets('Arabic: Arabic labels, layout left to right', (tester) async {
    await openSession(
      tester,
      overridesFor(MockDb.seed(now: inWindow)),
      Sessions.mondayTajweed,
      locale: ar,
    );

    expect(
      Directionality.of(tester.element(key('session-title'))),
      TextDirection.ltr,
    );
    expect(text('ابدأ الحصة'), findsOneWidget);
    expect(text('خطة الدرس'), findsOneWidget);
    // Back arrow on the left, as in English.
    expect(
      tester.getCenter(find.byType(BackButton)).dx,
      lessThan(tester.getCenter(find.byType(AppBar)).dx),
    );
    expectNoTruncatedText(tester);
  });

  group('golden', () {
    testWidgets('scheduled, English', (tester) async {
      await openSession(
        tester,
        overridesFor(MockDb.seed(now: mondayNow)),
        Sessions.mondayTajweed,
      );
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile(golden('session_scheduled_en')),
      );
    });

    testWidgets('scheduled, Arabic', (tester) async {
      await openSession(
        tester,
        overridesFor(MockDb.seed(now: mondayNow)),
        Sessions.mondayTajweed,
        locale: ar,
      );
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile(golden('session_scheduled_ar')),
      );
    });

    testWidgets('live, English', (tester) async {
      final db = MockDb.seed(now: inWindow);
      await openSession(tester, overridesFor(db), Sessions.mondayTajweed);
      await tester.tap(key('session-start'));
      await tester.pumpAndSettle();
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile(golden('session_live_en')),
      );
    });
  });
}
