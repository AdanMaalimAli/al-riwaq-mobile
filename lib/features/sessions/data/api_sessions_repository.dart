import 'package:al_riwaq/core/api/api_client.dart';
import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/sessions/data/sessions_repository.dart';

class ApiSessionsRepository implements SessionsRepository {
  const new(this._api);

  final ApiClient _api;

  @override
  Future<Result<ClassSessionPage>> listSessions({
    required DateTime from,
    required DateTime to,
    String? classGroupId,
    List<ClassStatus>? status,
    String? cursor,
    int limit = 20,
  }) => guard(
    () async => ClassSessionPage.fromJson(
      await _api.get(
        '/sessions',
        query: {
          'from': from.toUtc().toIso8601String(),
          'to': to.toUtc().toIso8601String(),
          'classGroupId': classGroupId,
          'status': status?.map((s) => s.name.toUpperCase()).toList(),
          'cursor': cursor,
          'limit': limit,
        },
      ),
    ),
  );

  @override
  Future<Result<ClassSessionDetail>> getSession(String sessionId) => guard(
    () async =>
        ClassSessionDetail.fromJson(await _api.get('/sessions/$sessionId')),
  );

  @override
  Future<Result<ClassSession>> startSession(String sessionId) => guard(
    () async =>
        ClassSession.fromJson(await _api.post('/sessions/$sessionId/start')),
  );

  @override
  Future<Result<ClassSession>> endSession(String sessionId) => guard(
    () async =>
        ClassSession.fromJson(await _api.post('/sessions/$sessionId/end')),
  );
}
