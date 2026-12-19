import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/features/schedule/providers/schedule_notifier.dart';
import 'package:al_riwaq/features/sessions/domain/session_timeline.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/app_overrides.dart';
import '../schedule_fakes.dart';

void main() {
  late MockDb db;
  late FakeSessions sessions;

  setUp(() {
    db = MockDb.seed(now: mondayNow);
    sessions = FakeSessions(db);
  });

  ProviderContainer containerFor({FakeSessions? repo}) =>
      ProviderContainer.test(
        overrides: mockOverrides(db, sessions: repo ?? sessions),
        retry: (_, _) => null,
      );

  DateTime day(int d) => DateTime.utc(2026, 12, d);
  List<String> idsOf(ScheduleDay d) => [
    for (final s in d.sessions) s.session.id,
  ];

  test('opens on today in a Monday–Sunday week of own sessions', () async {
    final state = await containerFor().read(scheduleProvider.future);

    expect(state.today, day(14));
    expect(state.selectedDay, day(14));
    expect(state.isTodaySelected, isTrue);
    expect(state.days.map((d) => d.date), [
      for (var d = 14; d <= 20; d++) day(d),
    ]);
    // Thursday includes the substitution; Friday's only class is cancelled.
    expect(state.days.map((d) => d.classCount), [3, 2, 2, 3, 0, 1, 2]);
    expect(state.days.map((d) => d.hasClasses), [
      true, true, true, true, false, true, true, //
    ]);

    final monday = state.selected;
    expect(idsOf(monday), [
      'session_class_hifz_a_20261214',
      'session_class_tajweed_a_20261214',
      'session_class_hifz_b_20261214',
    ]);
    expect(monday.sessions.map((s) => s.status), [
      SessionTimeStatus.done,
      SessionTimeStatus.next,
      SessionTimeStatus.later,
    ]);
    expect(monday.totalMinutes, 60 + 45 + 45);
    expect(state.minutesUntilNext, 25);
    expect(state.canAddSession, isFalse);
    expect(state.timezone, 'Africa/Nairobi');
    expect(sessions.calls, 1);
  });

  test('selecting a day in the loaded week does not refetch', () async {
    final container = containerFor();
    await container.read(scheduleProvider.future);

    container.read(scheduleProvider.notifier).selectDay(day(16));
    final state = container.read(scheduleProvider).requireValue;

    expect(state.selectedDay, day(16));
    expect(state.isTodaySelected, isFalse);
    expect(idsOf(state.selected), [
      'session_class_tajweed_a_20261216',
      'session_class_hifz_b_20261216',
    ]);
    expect(state.selected.sessions.map((s) => s.status), [
      SessionTimeStatus.later,
      SessionTimeStatus.later,
    ]);
    expect(sessions.calls, 1);
  });

  test('Sunday belongs to the week that started on Monday', () async {
    final container = containerFor();
    await container.read(scheduleProvider.future);

    container.read(scheduleProvider.notifier).selectDay(day(20));

    final state = container.read(scheduleProvider).requireValue;
    expect(state.days.first.date, day(14));
    expect(sessions.calls, 1);
  });

  test('next week loads, keeps the weekday, and has no "next"', () async {
    final container = containerFor();
    await container.read(scheduleProvider.future);

    container.read(scheduleProvider.notifier).nextWeek();
    expect(container.read(scheduleProvider).isLoading, isTrue);
    final state = await container.read(scheduleProvider.future);

    expect(state.selectedDay, day(21));
    expect(state.days.first.date, day(21));
    expect(state.days.last.date, day(27));
    // Earlier sessions (this week) come first, so nothing here is "next".
    final all = state.days.expand((d) => d.sessions).toList();
    expect(all, hasLength(13));
    expect(all.every((s) => s.status == SessionTimeStatus.later), isTrue);
    expect(state.minutesUntilNext, isNull);
    expect(sessions.calls, 2);
  });

  test('previous week, then Today returns to today', () async {
    final container = containerFor();
    await container.read(scheduleProvider.future);
    final notifier = container.read(scheduleProvider.notifier)..previousWeek();
    var state = await container.read(scheduleProvider.future);

    expect(state.selectedDay, day(7));
    expect(state.days.first.date, day(7));
    final all = state.days.expand((d) => d.sessions).toList();
    expect(all, hasLength(13));
    expect(all.every((s) => s.status == SessionTimeStatus.done), isTrue);

    notifier.goToToday();
    state = await container.read(scheduleProvider.future);
    expect(state.selectedDay, day(14));
    expect(state.isTodaySelected, isTrue);
  });

  test('days follow the Markaz calendar, not UTC', () async {
    // 00:30 Tuesday in Nairobi is still Monday (21:30) in UTC.
    final late = movedSession(
      db,
      'session_class_hifz_b_20261214',
      DateTime.utc(2026, 12, 14, 21, 30),
      newId: 'late_night',
    );
    db.sessions[late.id] = late;

    final state = await containerFor().read(scheduleProvider.future);

    expect(idsOf(state.days[0]), isNot(contains('late_night')));
    expect(idsOf(state.days[1]).first, 'late_night');
  });

  test("only the tutor's own sessions are shown", () async {
    final other = movedSession(
      db,
      'session_class_hifz_b_20261214',
      DateTime.utc(2026, 12, 14, 16),
      newId: 'someone_else',
      tutorId: 'user_other_tutor',
    );
    final repo = FakeSessions(db, extra: [other]);

    final state = await containerFor(repo: repo).read(scheduleProvider.future);

    expect(idsOf(state.selected), isNot(contains('someone_else')));
    expect(state.selected.classCount, 3);
  });

  test('cancelled sessions are listed but not counted or dotted', () async {
    // Seeded: Friday's Tajweed is cancelled.
    final state = await containerFor().read(scheduleProvider.future);
    final friday = state.days[4];

    expect(friday.sessions.single.status, SessionTimeStatus.cancelled);
    expect(friday.classCount, 0);
    expect(friday.totalMinutes, 0);
    expect(friday.hasClasses, isFalse);
  });

  test('a class Ahmed covers for another tutor is his', () async {
    final state = await containerFor().read(scheduleProvider.future);
    final thursday = state.days[3];

    expect(idsOf(thursday), [
      'session_class_hifz_a_20261217',
      'session_class_hifz_c_20261217', // 10:00, Omar's Group C
      'session_class_hifz_b_20261217',
    ]);
    expect(thursday.sessions[1].session.classGroup.name, 'Group C');
    // Omar's own Tuesday session is not in Ahmed's week.
    expect(
      idsOf(state.days[1]),
      isNot(contains('session_class_hifz_c_20261215')),
    );
  });

  test('owners can add sessions', () async {
    db.membership = db.membership.copyWith(role: MemberRole.owner);

    final state = await containerFor().read(scheduleProvider.future);

    expect(state.canAddSession, isTrue);
  });

  test('refresh refetches and keeps the selected day', () async {
    final container = containerFor();
    await container.read(scheduleProvider.future);
    final notifier = container.read(scheduleProvider.notifier)
      ..selectDay(day(17));

    await notifier.refresh();

    expect(container.read(scheduleProvider).requireValue.selectedDay, day(17));
    expect(sessions.calls, 2);
  });

  test('a repository failure becomes the error state', () async {
    final container = containerFor(repo: FakeSessions(db, failures: 1));

    await expectLater(
      container.read(scheduleProvider.future),
      throwsA(anything),
    );
    expect(container.read(scheduleProvider).hasError, isTrue);
  });
}
