import 'dart:async';

import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/core/router/app_router.dart';
import 'package:al_riwaq/features/attendance/data/pending_attendance_store.dart';
import 'package:al_riwaq/features/attendance/providers/attendance_sync.dart';
import 'package:al_riwaq/features/attendance/ui/attendance_screen.dart';
import 'package:al_riwaq/main.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/app_overrides.dart';
import '../../../helpers/golden.dart';
import '../../../helpers/pump_app.dart';
import '../../sessions/session_fakes.dart';
import '../attendance_fakes.dart';

void main() {
  // Monday 16:05: Tajweed (16:30, six students) is unmarked; Hifz A (06:30)
  // is done and marked.
  const tajweed = Sessions.mondayTajweed;

  late MockDb db;
  late ControlledAttendance repo;
  late InMemoryPendingAttendanceStore store;

  setUp(() {
    db = MockDb.seed(now: mondayNow);
    repo = ControlledAttendance(db);
    store = InMemoryPendingAttendanceStore();
  });

  List<Override> overrides({Duration latency = Duration.zero, DateTime? now}) =>
      mockOverrides(
        db,
        now: now,
        latency: latency,
        attendance: latency == Duration.zero ? repo : null,
        pendingAttendance: store,
      );

  ProviderContainer container(WidgetTester tester) =>
      ProviderScope.containerOf(tester.element(find.byType(AlRiwaqApp)));

  /// The app on Home, then [paths] pushed in order.
  Future<void> open(
    WidgetTester tester,
    List<String> paths, {
    Locale? locale,
    DateTime? now,
    bool settle = true,
  }) async {
    tester.usePhoneSize();
    await tester.pumpFullApp(overrides(now: now), locale: locale);
    final router = container(tester).read(routerProvider);
    for (final p in paths) {
      unawaited(router.push(p));
      await tester.pumpAndSettle();
    }
    if (!settle) return;
    await tester.pumpAndSettle();
  }

  Future<void> openAttendance(
    WidgetTester tester, [
    String id = tajweed,
    Locale? locale,
  ]) => open(tester, [AppRoutes.attendance(id)], locale: locale);

  Finder key(String k) => find.byKey(Key(k));
  Finder text(String t) => findText(t);
  Finder toggle(String student, AttendanceStatus s) =>
      key('attendance-$student-${s.name}');
  bool saveEnabled(WidgetTester tester) =>
      tester.widget<FilledButton>(key('attendance-save')).onPressed != null;
  AttendanceStatus? saved(String session, String student) =>
      db.attendance[session]?[student]?.status;

  Future<void> tap(WidgetTester tester, Finder f) async {
    await tester.ensureVisible(f);
    await tester.tap(f);
    await tester.pumpAndSettle();
  }

  testWidgets('loading shows the skeleton, then the roster', (tester) async {
    tester.usePhoneSize();
    await tester.pumpFullApp(
      overrides(latency: const Duration(milliseconds: 300)),
    );
    unawaited(
      container(tester)
          .read(routerProvider)
          .push(AppRoutes.attendance(tajweed)),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(key('attendance-skeleton'), findsOneWidget);
    expect(find.bySemanticsLabel('Loading attendance'), findsOneWidget);

    // Home, underneath, finishes loading too (no timers left); it starts
    // once the role is known.
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    expect(key('attendance-skeleton'), findsNothing);
    expect(text('Tajweed Level 2 · Group A · Monday 14 Dec'), findsOneWidget);
    expect(text('Yusuf Ali'), findsOneWidget);
  });

  testWidgets('starts unmarked: counts, no search, Save disabled', (
    tester,
  ) async {
    await openAttendance(tester);

    expect(text('Present 0'), findsOneWidget);
    expect(text('Absent 0'), findsOneWidget);
    expect(text('Late 0'), findsOneWidget);
    expect(text('Not marked 6'), findsOneWidget);
    expect(key('attendance-search'), findsNothing);
    expect(saveEnabled(tester), isFalse);
    // 44×44 toggles.
    expect(
      tester.getSize(toggle('user_yusuf', AttendanceStatus.present)),
      const Size(44, 44),
    );
  });

  testWidgets('marking updates the counts and enables Save', (tester) async {
    await openAttendance(tester);

    await tap(tester, toggle('user_yusuf', AttendanceStatus.present));
    await tap(tester, toggle('user_maryam', AttendanceStatus.absent));
    await tap(tester, toggle('user_hafsa', AttendanceStatus.late));
    // Changing a mark moves the count.
    await tap(tester, toggle('user_maryam', AttendanceStatus.late));

    expect(text('Present 1'), findsOneWidget);
    expect(text('Absent 0'), findsOneWidget);
    expect(text('Late 2'), findsOneWidget);
    expect(text('Not marked 3'), findsOneWidget);
    expect(saveEnabled(tester), isTrue);
    expect(
      tester.getSemantics(toggle('user_maryam', AttendanceStatus.late)),
      matchesSemantics(
        label: 'Late',
        isButton: true,
        hasSelectedState: true,
        isSelected: true,
        hasTapAction: true,
        hasEnabledState: true,
        isEnabled: true,
      ),
    );
  });

  testWidgets('Mark all present', (tester) async {
    await openAttendance(tester);

    await tap(tester, toggle('user_yusuf', AttendanceStatus.absent));
    await tap(tester, key('attendance-mark-all'));

    expect(text('Present 6'), findsOneWidget);
    expect(text('Absent 0'), findsOneWidget);
    expect(text('Not marked 0'), findsOneWidget);
  });

  group('unsaved changes', () {
    testWidgets('leaving asks first; Keep editing stays, Discard leaves', (
      tester,
    ) async {
      await openAttendance(tester);
      await tap(tester, toggle('user_yusuf', AttendanceStatus.present));

      await tap(tester, find.byType(BackButton));
      expect(text('Discard changes?'), findsOneWidget);
      await tap(tester, key('discard-keep-editing'));
      expect(find.byType(AttendanceScreen), findsOneWidget);
      expect(text('Present 1'), findsOneWidget);

      await tap(tester, find.byType(BackButton));
      await tap(tester, key('discard-confirm'));
      expect(find.byType(AttendanceScreen), findsNothing);
      expect(saved(tajweed, 'user_yusuf'), isNull);
    });

    testWidgets('nothing changed: leaves without asking', (tester) async {
      await openAttendance(tester);

      await tap(tester, find.byType(BackButton));

      expect(text('Discard changes?'), findsNothing);
      expect(find.byType(AttendanceScreen), findsNothing);
    });
  });

  testWidgets(
    'saving sends one PUT, shows Saved, and Home and the class screen '
    'show the counts',
    (tester) async {
      await open(tester, [
        AppRoutes.classDetail(tajweed),
        AppRoutes.attendance(tajweed),
      ]);
      await tap(tester, toggle('user_yusuf', AttendanceStatus.present));
      await tap(tester, toggle('user_maryam', AttendanceStatus.late));

      await tap(tester, key('attendance-save'));

      expect(repo.puts, 1);
      expect(saved(tajweed, 'user_yusuf'), AttendanceStatus.present);
      expect(saved(tajweed, 'user_maryam'), AttendanceStatus.late);
      expect(saved(tajweed, 'user_hafsa'), isNull);
      expect(
        find.descendant(of: key('attendance-save'), matching: text('Saved')),
        findsOneWidget,
      );
      expect(saveEnabled(tester), isFalse);

      // Saved: leaving doesn't ask.
      await tap(tester, find.byType(BackButton));
      expect(text('Discard changes?'), findsNothing);
      expect(
        find.descendant(
          of: key('session-tool-attendance'),
          matching: text('2 of 6 attended'),
        ),
        findsOneWidget,
      );

      await tap(tester, find.byType(BackButton));
      expect(
        find.descendant(
          of: key('home-session-$tajweed'),
          matching: find.textContaining('2 of 6 attended'),
        ),
        findsOneWidget,
      );
    },
  );

  testWidgets('a refused save keeps the changes and says why', (tester) async {
    repo.failure = const ServerFailure(code: 'INTERNAL', statusCode: 500);
    await openAttendance(tester);
    await tap(tester, toggle('user_yusuf', AttendanceStatus.present));

    await tap(tester, key('attendance-save'));

    expect(
      text(
        "Couldn't save attendance. "
        "The server couldn't complete this. Try again shortly.",
      ),
      findsOneWidget,
    );
    expect(saved(tajweed, 'user_yusuf'), isNull);
    expect(saveEnabled(tester), isTrue);
    expect(key('attendance-offline'), findsNothing);
    expect(await store.all(), isEmpty);
  });

  testWidgets('offline: queued with a banner, sent when back online', (
    tester,
  ) async {
    repo.offline = true;
    await openAttendance(tester);
    await tap(tester, toggle('user_yusuf', AttendanceStatus.absent));
    await tap(tester, key('attendance-save'));

    expect(text('Saved offline, will sync'), findsOneWidget);
    expect(saveEnabled(tester), isFalse);
    expect(saved(tajweed, 'user_yusuf'), isNull);
    final queued = (await store.forSession(tajweed))!;
    expect(queued.items.single.status, AttendanceStatus.absent);

    // Another change while offline joins the queued one.
    await tap(tester, toggle('user_maryam', AttendanceStatus.present));
    await tap(tester, key('attendance-save'));
    expect((await store.forSession(tajweed))!.items, hasLength(2));

    // Still offline: a retry leaves it queued.
    await container(tester).read(attendanceSyncProvider.notifier).sync();
    await tester.pumpAndSettle();
    expect(key('attendance-offline'), findsOneWidget);

    // Read-only until the subscription is paid: kept as well.
    repo
      ..offline = false
      ..failure = const RestrictedFailure(
        MarkazRestriction.subscriptionPastDue,
      );
    await container(tester).read(attendanceSyncProvider.notifier).sync();
    await tester.pumpAndSettle();
    expect(await store.all(), hasLength(1));

    repo.failure = null;
    await container(tester).read(attendanceSyncProvider.notifier).sync();
    await tester.pumpAndSettle();

    expect(key('attendance-offline'), findsNothing);
    expect(await store.all(), isEmpty);
    expect(saved(tajweed, 'user_yusuf'), AttendanceStatus.absent);
    expect(saved(tajweed, 'user_maryam'), AttendanceStatus.present);
  });

  testWidgets('queued marks show when the screen opens again', (tester) async {
    await store.put(tajweed, [
      AttendanceUpsertItem(
        studentId: 'user_yusuf',
        status: AttendanceStatus.late,
      ),
    ]);
    repo.offline = true;
    await openAttendance(tester);

    expect(key('attendance-offline'), findsOneWidget);
    expect(text('Late 1'), findsOneWidget);
    expect(saveEnabled(tester), isFalse);
  });

  group('note', () {
    testWidgets('long-press adds a note, saved with the marks', (tester) async {
      await openAttendance(tester);
      await tap(tester, toggle('user_yusuf', AttendanceStatus.late));

      await tester.longPress(key('attendance-row-user_yusuf'));
      await tester.pumpAndSettle();
      expect(text('Note for Yusuf Ali'), findsOneWidget);
      await tester.enterText(key('attendance-note-field'), 'Bus was late ');
      await tap(tester, key('attendance-note-save'));

      expect(
        tester.widget<Text>(key('attendance-note-user_yusuf')).data,
        contains('Bus was late'),
      );
      await tap(tester, key('attendance-save'));
      expect(db.attendance[tajweed]!['user_yusuf']!.note, 'Bus was late');
    });

    testWidgets('an unmarked student needs a mark first', (tester) async {
      await openAttendance(tester);

      await tester.longPress(key('attendance-row-user_yusuf'));
      await tester.pumpAndSettle();

      expect(text('Mark the student first, then add a note.'), findsOneWidget);
      expect(key('attendance-note-field'), findsNothing);
    });
  });

  testWidgets('more than 15 students: search by name', (tester) async {
    for (var i = 0; i < 10; i++) {
      db.enrollments.add(
        Enrollment(
          id: 'enr_extra_$i',
          markazId: MockDb.markazId,
          classGroupId: 'class_tajweed_a',
          studentId: 'user_extra_$i',
          active: true,
          enrolledAt: DateTime.utc(2026, 3),
          endedAt: null,
          student: UserSummary(
            id: 'user_extra_$i',
            firstName: 'Extra',
            lastName: 'Student $i',
            imageUrl: null,
          ),
        ),
      );
    }
    await openAttendance(tester);
    expect(text('Not marked 16'), findsOneWidget);

    await tester.enterText(key('attendance-search'), 'yus');
    await tester.pumpAndSettle();
    expect(text('Yusuf Ali'), findsOneWidget);
    expect(text('Maryam Abdi'), findsNothing);

    await tester.enterText(key('attendance-search'), 'zzz');
    await tester.pumpAndSettle();
    expect(text('No students match'), findsOneWidget);
  });

  group('read-only', () {
    testWidgets("the class tutor sees a covered class but can't change it", (
      tester,
    ) async {
      coverBy(db, tajweed);
      await openAttendance(tester);

      expect(
        text(
          'View only: the tutor teaching this class or an owner marks '
          'attendance.',
        ),
        findsOneWidget,
      );
      expect(key('attendance-save'), findsNothing);
      expect(key('attendance-mark-all'), findsNothing);
      await tester.tap(toggle('user_yusuf', AttendanceStatus.present));
      await tester.pumpAndSettle();
      expect(text('Present 0'), findsOneWidget);
    });

    testWidgets('more than 7 days after the class', (tester) async {
      // Monday 7 Dec ended 17:15; the next Tuesday 18:00 is past 7 days.
      await open(tester, [
        AppRoutes.attendance('session_class_tajweed_a_20261207'),
      ], now: DateTime.utc(2026, 12, 15, 15));

      expect(
        text(
          'View only: attendance can be changed up to 7 days after the '
          'class.',
        ),
        findsOneWidget,
      );
      expect(key('attendance-save'), findsNothing);
    });

    testWidgets('a cancelled class', (tester) async {
      await openAttendance(tester, Sessions.fridayCancelled);

      expect(key('attendance-read-only'), findsOneWidget);
      expect(key('attendance-save'), findsNothing);
    });
  });

  testWidgets('Arabic: translated, left to right, nothing cut off', (
    tester,
  ) async {
    await openAttendance(tester, Sessions.mondayHifzA, ar);

    expect(text('الحضور'), findsWidgets);
    expect(text('حفظ الحضور'), findsOneWidget);
    expect(
      Directionality.of(tester.element(key('attendance-content'))),
      TextDirection.ltr,
    );
    expectNoTruncatedText(tester);
  });

  group('golden', () {
    // Hifz A is done and marked, with a late note.
    testWidgets('marked, English', (tester) async {
      await openAttendance(tester, Sessions.mondayHifzA);
      await tap(tester, toggle('user_bilal', AttendanceStatus.absent));
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile(golden('attendance_en')),
      );
    });

    testWidgets('marked, Arabic', (tester) async {
      await openAttendance(tester, Sessions.mondayHifzA, ar);
      await tap(tester, toggle('user_bilal', AttendanceStatus.absent));
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile(golden('attendance_ar')),
      );
    });
  });
}
