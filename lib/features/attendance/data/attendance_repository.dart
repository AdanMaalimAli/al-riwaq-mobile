import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/attendance/data/mock_attendance_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// `GET` and `PUT /sessions/:id/attendance`.
abstract interface class AttendanceRepository {
  /// One entry per enrolled student; `attendance` is null until marked.
  Future<Result<AttendanceRosterPage>> getAttendance(String sessionId);

  /// Upserts every item or none; returns the full roster.
  Future<Result<AttendanceRosterPage>> putAttendance(
    String sessionId,
    AttendanceBulkUpsert body,
  );
}

final attendanceRepositoryProvider = Provider<AttendanceRepository>(
  (ref) => MockAttendanceRepository(ref.watch(mockDbProvider)),
);
