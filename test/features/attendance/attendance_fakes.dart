import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/attendance/data/mock_attendance_repository.dart';

/// The mock, where saving can be made to fail: [offline] fails it with
/// [NetworkFailure], [failure] with anything else.
class ControlledAttendance extends MockAttendanceRepository {
  new(super.db) : super(latency: Duration.zero);

  bool offline = false;
  Failure? failure;

  /// PUTs that reached the mock.
  int puts = 0;

  @override
  Future<Result<AttendanceRosterPage>> putAttendance(
    String sessionId,
    AttendanceBulkUpsert body,
  ) async {
    if (offline) return const Err(NetworkFailure());
    if (failure case final f?) return Err(f);
    puts++;
    return await super.putAttendance(sessionId, body);
  }
}
