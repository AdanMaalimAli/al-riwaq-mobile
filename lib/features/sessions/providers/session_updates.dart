import 'package:al_riwaq/core/api/api_models.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Sessions changed in this app run (started or ended), latest version by
/// id, including an optimistic change that may still roll back. Home and
/// Schedule lay these over what they fetched, so a change shows everywhere
/// at once, without refetching.
class SessionUpdates extends Notifier<Map<String, ClassSession>> {
  @override
  Map<String, ClassSession> build() => const {};

  void put(ClassSession session) => state = {...state, session.id: session};

  void remove(String id) => state = {...state}..remove(id);
}

final sessionUpdatesProvider =
    NotifierProvider<SessionUpdates, Map<String, ClassSession>>(
      SessionUpdates.new,
    );

/// [fetched] with [updates] applied. A local update wins unless the fetched
/// copy is newer (changed elsewhere since).
List<ClassSession> applySessionUpdates(
  List<ClassSession> fetched,
  Map<String, ClassSession> updates,
) => [
  for (final s in fetched)
    switch (updates[s.id]) {
      final u? when !s.updatedAt.isAfter(u.updatedAt) => u,
      _ => s,
    },
];

/// The list form of a session detail, for [SessionUpdates].
ClassSession classSessionOf(ClassSessionDetail d) => ClassSession(
  id: d.id,
  markazId: d.markazId,
  classGroupId: d.classGroupId,
  tutorId: d.tutorId,
  scheduleRuleId: d.scheduleRuleId,
  lessonId: d.lessonId,
  topic: d.topic,
  startsAt: d.startsAt,
  endsAt: d.endsAt,
  mode: d.mode,
  status: d.status,
  meetingUrl: d.meetingUrl,
  location: d.location,
  startedAt: d.startedAt,
  endedAt: d.endedAt,
  cancelReason: d.cancelReason,
  createdAt: d.createdAt,
  updatedAt: d.updatedAt,
  classGroup: ClassGroupSummary(
    id: d.classGroup.id,
    name: d.classGroup.name,
    courseId: d.classGroup.courseId,
    course: d.classGroup.course,
    studentCount: d.classGroup.studentCount,
  ),
  lesson: switch (d.lesson) {
    final l? => LessonSummary(id: l.id, position: l.position, title: l.title),
    null => null,
  },
);
