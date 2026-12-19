import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/paging.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/sessions/data/sessions_repository.dart';

/// Where a session stands relative to now, as Home and Schedule show it.
enum SessionTimeStatus {
  /// Ended (DONE).
  done,

  /// In progress (LIVE).
  live,

  /// The next session to teach.
  next,

  /// Scheduled, after the next one.
  later,

  /// Its time has passed but it was never started.
  notStarted,

  /// CANCELLED.
  cancelled,
}

class TimedSession {
  const new({required this.session, required this.status});

  final ClassSession session;
  final SessionTimeStatus status;

  /// Length in minutes.
  int get minutes => session.endsAt.difference(session.startsAt).inMinutes;
}

/// Sorts [sessions] by start and gives each a [SessionTimeStatus].
///
/// A LIVE session is current, so then nothing is "next". Otherwise "next" is
/// the first SCHEDULED session that hasn't ended yet. Pass `allowNext: false`
/// when the list can't contain the real next session (a future week: an
/// earlier one may come first), so its first session shows as later.
List<TimedSession> classifySessions(
  List<ClassSession> sessions,
  DateTime now, {
  bool allowNext = true,
}) {
  final sorted = [...sessions]
    ..sort((a, b) => a.startsAt.compareTo(b.startsAt));
  final live = sorted.where((s) => s.status == ClassStatus.live).firstOrNull;
  final next = live != null || !allowNext
      ? null
      : sorted
            .where(
              (s) => s.status == ClassStatus.scheduled && s.endsAt.isAfter(now),
            )
            .firstOrNull;
  return [
    for (final s in sorted)
      TimedSession(
        session: s,
        status: switch (s.status) {
          ClassStatus.done => SessionTimeStatus.done,
          ClassStatus.cancelled => SessionTimeStatus.cancelled,
          ClassStatus.live => SessionTimeStatus.live,
          ClassStatus.scheduled when s.id == next?.id => SessionTimeStatus.next,
          ClassStatus.scheduled when !s.endsAt.isAfter(now) =>
            SessionTimeStatus.notStarted,
          ClassStatus.scheduled => SessionTimeStatus.later,
        },
      ),
  ];
}

/// Whole minutes from [now] until [start], rounded up; 0 once it's due.
int minutesUntil(DateTime start, DateTime now) {
  final seconds = start.difference(now).inSeconds;
  return seconds <= 0 ? 0 : (seconds / 60).ceil();
}

/// Every session starting in `[from, to)`, across all pages.
Future<Result<List<ClassSession>>> fetchAllSessions(
  SessionsRepository repo, {
  required DateTime from,
  required DateTime to,
}) => collectPages(
  (cursor) async => switch (await repo.listSessions(
    from: from,
    to: to,
    cursor: cursor,
    limit: 100,
  )) {
    Ok(:final value) => Ok((value.items, value.nextCursor)),
    Err(:final failure) => Err(failure),
  },
);
