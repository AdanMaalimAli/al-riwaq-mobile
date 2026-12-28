import 'package:al_riwaq/core/api/api_client.dart';
import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/attendance/data/attendance_repository.dart';

class ApiAttendanceRepository implements AttendanceRepository {
  const new(this._api);

  final ApiClient _api;

  @override
  Future<Result<AttendanceRosterPage>> getAttendance(String sessionId) => guard(
    () async => AttendanceRosterPage.fromJson(
      await _api.get('/sessions/$sessionId/attendance'),
    ),
  );

  @override
  Future<Result<AttendanceRosterPage>> putAttendance(
    String sessionId,
    AttendanceBulkUpsert body,
  ) => guard(
    () async => AttendanceRosterPage.fromJson(
      await _api.put('/sessions/$sessionId/attendance', body: body.toJson()),
    ),
  );
}
