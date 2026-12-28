import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/mock/mock_repository.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/sessions/data/sessions_repository.dart';

class MockSessionsRepository extends MockRepository
    implements SessionsRepository {
  new(this.db, {super.latency});

  final MockDb db;

  static const _maxRange = Duration(days: 31);

  @override
  Future<Result<ClassSessionPage>> listSessions({
    required DateTime from,
    required DateTime to,
    String? classGroupId,
    List<ClassStatus>? status,
    String? cursor,
    int limit = 20,
  }) => run(() {
    if (!to.isAfter(from)) throw validationFailure('to must be after from');
    if (to.difference(from) > _maxRange) {
      throw validationFailure('range may span at most 31 days');
    }
    final all =
        db.sessions.values
            .where(
              (s) =>
                  (db.isOwner || s.tutorId == MockDb.tutorId) &&
                  !s.startsAt.isBefore(from) &&
                  s.startsAt.isBefore(to) &&
                  (classGroupId == null || s.classGroupId == classGroupId) &&
                  (status == null ||
                      status.isEmpty ||
                      status.contains(s.status)),
            )
            .toList()
          ..sort((a, b) => a.startsAt.compareTo(b.startsAt));
    final page = paginate(all, cursor: cursor, limit: limit);
    return ClassSessionPage(items: page.items, nextCursor: page.nextCursor);
  });

  @override
  Future<Result<ClassSessionDetail>> getSession(String sessionId) => run(() {
    final s = _visibleSession(sessionId);
    final lesson = s.lessonId == null ? null : db.lessonDetails[s.lessonId];
    return ClassSessionDetail(
      id: s.id,
      markazId: s.markazId,
      classGroupId: s.classGroupId,
      tutorId: s.tutorId,
      scheduleRuleId: s.scheduleRuleId,
      lessonId: s.lessonId,
      topic: s.topic,
      startsAt: s.startsAt,
      endsAt: s.endsAt,
      mode: s.mode,
      status: s.status,
      meetingUrl: s.meetingUrl,
      location: s.location,
      startedAt: s.startedAt,
      endedAt: s.endedAt,
      cancelReason: s.cancelReason,
      createdAt: s.createdAt,
      updatedAt: s.updatedAt,
      classGroup: db.classGroupDetail(s.classGroupId),
      tutor: db.userSummary(s.tutorId),
      lesson: lesson,
      canManage: _canManage(s),
    );
  });

  @override
  Future<Result<ClassSession>> startSession(String sessionId) => run(() {
    final s = _manageableSession(sessionId);
    switch (s.status) {
      case ClassStatus.live:
        return s;
      case ClassStatus.scheduled:
        final now = db.clock();
        return db.sessions[s.id] = s.copyWith(
          status: ClassStatus.live,
          startedAt: now,
          updatedAt: now,
        );
      case ClassStatus.done:
      case ClassStatus.cancelled:
        throw conflictFailure('Session is ${s.status.name} and cannot start');
    }
  });

  @override
  Future<Result<ClassSession>> endSession(String sessionId) => run(() {
    final s = _manageableSession(sessionId);
    switch (s.status) {
      case ClassStatus.done:
        return s;
      case ClassStatus.live:
        final now = db.clock();
        return db.sessions[s.id] = s.copyWith(
          status: ClassStatus.done,
          endedAt: now,
          updatedAt: now,
        );
      case ClassStatus.scheduled:
      case ClassStatus.cancelled:
        throw conflictFailure('Session is ${s.status.name} and cannot end');
    }
  });

  ClassSession _visibleSession(String id) => db.visibleSession(id);

  bool _canManage(ClassSession s) => db.canManage(s);

  ClassSession _manageableSession(String id) => db.manageableSession(id);
}
