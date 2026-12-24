import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/mock/mock_repository.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/students/data/students_repository.dart';

class MockStudentsRepository extends MockRepository
    implements StudentsRepository {
  new(this.db, {super.latency});

  final MockDb db;

  @override
  Future<Result<StudentPage>> listStudents({
    String? q,
    String? courseId,
    String? classGroupId,
    String? cursor,
    int limit = 20,
  }) => run(() {
    final query = q?.trim().toLowerCase();
    final all =
        db.studentIdsOf(MockDb.tutorId).map(_student).where((s) {
          final name = '${s.firstName ?? ''} ${s.lastName ?? ''}'.toLowerCase();
          return (query == null || query.isEmpty || name.contains(query)) &&
              (courseId == null ||
                  s.enrollments.any(
                    (e) => e.classGroup.courseId == courseId,
                  )) &&
              (classGroupId == null ||
                  s.enrollments.any((e) => e.classGroupId == classGroupId));
        }).toList()..sort(
          (a, b) => (a.firstName ?? '').compareTo(b.firstName ?? ''),
        );
    final page = paginate(all, cursor: cursor, limit: limit);
    return StudentPage(
      items: page.items,
      nextCursor: page.nextCursor,
      total: all.length,
    );
  });

  @override
  Future<Result<StudentDetail>> getStudent(String studentId) => run(() {
    _checkInScope(studentId);
    final s = _student(studentId);
    final marks = _recentMarks(studentId);
    return StudentDetail(
      id: s.id,
      firstName: s.firstName,
      lastName: s.lastName,
      imageUrl: s.imageUrl,
      enrollments: s.enrollments,
      progress: s.progress,
      parentLinks: db.guardians.where((g) => g.studentId == studentId).toList(),
      attendedLast30Days: marks
          .where(
            (m) => m == AttendanceStatus.present || m == AttendanceStatus.late,
          )
          .length,
      markedLast30Days: marks.length,
    );
  });

  @override
  Future<Result<StudentProgressPage>> getStudentProgress(String studentId) =>
      run(() {
        _checkInScope(studentId);
        return StudentProgressPage(
          items: _progress(studentId),
          nextCursor: null,
        );
      });

  /// The student's marks of the last 30 days in the tutor's class groups.
  List<AttendanceStatus> _recentMarks(String studentId) {
    final groups = db.classGroupsOf(MockDb.tutorId).map((g) => g.id).toSet();
    final from = db.clock().subtract(const Duration(days: 30));
    return [
      for (final s in db.sessions.values)
        if (groups.contains(s.classGroupId) && !s.startsAt.isBefore(from))
          ?db.attendance[s.id]?[studentId]?.status,
    ];
  }

  /// Students outside the tutor's classes are 404, as in the API.
  void _checkInScope(String studentId) {
    if (!db.studentIdsOf(MockDb.tutorId).contains(studentId)) {
      throw const NotFoundFailure();
    }
  }

  Student _student(String id) {
    final u = db.userSummary(id);
    final ownGroups = db.classGroupsOf(MockDb.tutorId).map((g) => g.id).toSet();
    return Student(
      id: u.id,
      firstName: u.firstName,
      lastName: u.lastName,
      imageUrl: u.imageUrl,
      enrollments: [
        for (final e in db.enrollments)
          if (e.studentId == id &&
              e.active &&
              ownGroups.contains(e.classGroupId))
            StudentEnrollment(
              id: e.id,
              classGroupId: e.classGroupId,
              active: e.active,
              enrolledAt: e.enrolledAt,
              endedAt: e.endedAt,
              classGroup: db.classGroupSummary(e.classGroupId),
            ),
      ],
      progress: _progress(id),
    );
  }

  /// Progress limited to courses of the tutor's class groups.
  List<StudentProgress> _progress(String studentId) {
    final courses = db
        .classGroupsOf(MockDb.tutorId)
        .map((g) => g.courseId)
        .toSet();
    return db.progress
        .where((p) => p.studentId == studentId && courses.contains(p.courseId))
        .toList();
  }
}
