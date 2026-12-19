import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/mock/mock_repository.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/attendance/data/attendance_repository.dart';

class MockAttendanceRepository extends MockRepository
    implements AttendanceRepository {
  new(this.db, {super.latency});

  final MockDb db;

  @override
  Future<Result<AttendanceRosterPage>> getAttendance(String sessionId) =>
      run(() => _roster(_ownSession(sessionId)));

  @override
  Future<Result<AttendanceRosterPage>> putAttendance(
    String sessionId,
    AttendanceBulkUpsert body,
  ) => run(() {
    final session = _ownSession(sessionId);
    if (session.status == ClassStatus.cancelled) {
      throw conflictFailure('Session is cancelled');
    }
    if (body.items.isEmpty || body.items.length > 200) {
      throw validationFailure('items must have 1 to 200 entries');
    }
    final enrolled = {
      for (final e in db.enrollmentsOf(session.classGroupId)) e.studentId,
    };
    // Validate everything first: all items succeed or none do.
    for (final (i, item) in body.items.indexed) {
      if (!enrolled.contains(item.studentId)) {
        throw validationFailure(
          'items[$i].studentId: student is not enrolled in this class',
        );
      }
    }
    final rows = db.attendance.putIfAbsent(session.id, () => {});
    final now = db.clock();
    for (final item in body.items) {
      final existing = rows[item.studentId];
      rows[item.studentId] = existing == null
          ? Attendance(
              id: db.newId('att'),
              markazId: MockDb.markazId,
              sessionId: session.id,
              studentId: item.studentId,
              status: item.status,
              note: item.note,
              markedById: MockDb.tutorId,
              markedAt: now,
              updatedAt: now,
            )
          : existing.copyWith(
              status: item.status,
              note: item.note,
              markedById: MockDb.tutorId,
              updatedAt: now,
            );
    }
    return _roster(session);
  });

  AttendanceRosterPage _roster(ClassSession session) {
    final rows = db.attendance[session.id] ?? const {};
    final entries =
        [
          for (final e in db.enrollmentsOf(session.classGroupId))
            AttendanceRosterEntry(
              studentId: e.studentId,
              student: e.student,
              attendance: rows[e.studentId],
            ),
        ]..sort(
          (a, b) =>
              (a.student.firstName ?? '').compareTo(b.student.firstName ?? ''),
        );
    return AttendanceRosterPage(items: entries, nextCursor: null);
  }

  ClassSession _ownSession(String id) {
    final s = db.sessions[id];
    if (s == null || s.tutorId != MockDb.tutorId) {
      throw const NotFoundFailure();
    }
    return s;
  }
}
