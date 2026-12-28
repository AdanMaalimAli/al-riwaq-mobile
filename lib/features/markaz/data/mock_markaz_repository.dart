import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/mock/mock_repository.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/core/time/markaz_time.dart';
import 'package:al_riwaq/features/markaz/data/markaz_repository.dart';

/// Answers with Ahmed's empty second Markaz under the chosen name, so there
/// is something to switch to.
class MockMarkazRepository extends MockRepository implements MarkazRepository {
  const new(this.db, {super.latency});

  final MockDb db;

  @override
  Future<Result<MarkazDetail>> createMarkaz(
    MarkazCreate body, {
    required String idempotencyKey,
  }) => run(() {
    final name = body.name.trim();
    if (name.isEmpty || name.length > 100) {
      throw validationFailure('name must be 1 to 100 characters');
    }
    return MarkazDetail(
      id: MockDb.secondMarkazId,
      name: name,
      slug: 'new-markaz',
      logoUrl: null,
      description: body.description,
      country: body.country,
      timezone: body.timezone ?? MockDb.timezone,
      currency: body.currency ?? 'KES',
      status: MarkazStatus.pending,
      createdAt: db.now,
      updatedAt: db.now,
      subscription: null,
    );
  });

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
    int today(ClassStatus status) => db.sessions.values
        .where((s) => s.status == status)
        .where((s) => db.sessionDay(s) == isoDate(db.today))
        .length;
    return MarkazDashboard(
      students: students,
      tutors: tutors,
      parents: {for (final g in db.guardians) g.parentId}.length,
      courses: db.courses.length,
      classes: db.classGroups.values.where((g) => g.active).length,
      pendingInvitations: db.pendingInvitations,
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
          maxCourses: 5,
          maxTutors: 3,
        ),
        used: PlanUsage(
          maxStudents: students,
          maxCourses: db.courses.length,
          maxTutors: tutors + db.pendingInvitations,
        ),
      ),
    );
  });
}
