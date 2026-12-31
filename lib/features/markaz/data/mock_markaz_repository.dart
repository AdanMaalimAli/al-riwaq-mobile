import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/mock/mock_repository.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/core/time/markaz_time.dart';
import 'package:al_riwaq/features/markaz/data/markaz_repository.dart';

class MockMarkazRepository extends MockRepository implements MarkazRepository {
  const new(this.db, {super.latency});

  final MockDb db;

  @override
  Future<Result<MarkazDashboard>> getDashboard() => run(() {
    if (!db.isOwner) throw const ForbiddenFailure();
    final students = {
      for (final e in db.enrollments)
        if (e.active) e.studentId,
    }.length;
    // Owners who teach are not counted.
    final tutors = {
      for (final g in db.classGroups.values)
        if (g.tutorId != MockDb.tutorId) g.tutorId,
    }.length;
    final marks = [
      for (final MapEntry(key: id, value: rows) in db.attendance.entries)
        if (db.sessions[id]!.startsAt.isAfter(
          db.now.subtract(const Duration(days: 30)),
        ))
          for (final row in rows.values) row.status,
    ];
    final courses = db.courseDetails.values.where((c) => c.active).length;
    int today(ClassStatus status) => db.sessions.values
        .where((s) => s.status == status)
        .where((s) => db.sessionDay(s) == isoDate(db.today))
        .length;
    return MarkazDashboard(
      students: students,
      tutors: tutors,
      parents: db.parentIds.length,
      courses: courses,
      classes: db.classGroups.values.where((g) => g.active).length,
      pendingInvitations: db.pendingInvitations.length,
      sessionsToday: SessionsToday(
        scheduled: today(ClassStatus.scheduled),
        live: today(ClassStatus.live),
        done: today(ClassStatus.done),
        cancelled: today(ClassStatus.cancelled),
      ),
      attendedLast30Days: marks
          .where(
            (s) => s == AttendanceStatus.present || s == AttendanceStatus.late,
          )
          .length,
      markedLast30Days: marks.length,
      subscription: SubscriptionUsage(
        status: SubscriptionStatus.trialing,
        trialEndsAt: db.now.add(const Duration(days: 12)),
        plan: PlanSummary(
          code: 'starter',
          name: 'Starter',
          maxStudents: 30,
          maxCourses: MockDb.maxCourses,
          maxTutors: MockDb.maxTutors,
        ),
        used: PlanUsage(
          maxStudents: students,
          maxCourses: courses,
          maxTutors:
              tutors +
              db.pendingInvitations
                  .where((i) => i.role == MemberRole.tutor)
                  .length,
        ),
      ),
    );
  });
}
