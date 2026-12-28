import 'package:al_riwaq/core/api/api_client.dart';
import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/hifz/data/hifz_repository.dart';
import 'package:al_riwaq/features/hifz/domain/hifz_draft.dart';

class ApiHifzRepository implements HifzRepository {
  const new(this._api);

  final ApiClient _api;

  @override
  Future<Result<HifzRecordPage>> listForStudent(
    String studentId, {
    HifzType? type,
    String? from,
    String? to,
    String? cursor,
    int limit = 20,
  }) => guard(
    () async => HifzRecordPage.fromJson(
      await _api.get(
        '/students/$studentId/hifz',
        query: {
          'type': switch (type) {
            null => null,
            HifzType.newPassage => 'NEW',
            HifzType.recentRevision => 'RECENT_REVISION',
            HifzType.oldRevision => 'OLD_REVISION',
          },
          'from': from,
          'to': to,
          'cursor': cursor,
          'limit': limit,
        },
      ),
    ),
  );

  @override
  Future<Result<SessionHifz>> listForSession(String sessionId) => guard(
    () async =>
        SessionHifz.fromJson(await _api.get('/sessions/$sessionId/hifz')),
  );

  @override
  Future<Result<HifzRecord>> getRecord(String recordId) =>
      guard(() async => HifzRecord.fromJson(await _api.get('/hifz/$recordId')));

  @override
  Future<Result<HifzChange>> createRecord(
    String studentId,
    HifzRecordCreate body, {
    String? idempotencyKey,
  }) => guard(
    () async => HifzChange.fromJson(
      await _api.post(
        '/students/$studentId/hifz',
        body: body.toJson(),
        idempotencyKey: idempotencyKey,
      ),
    ),
  );

  @override
  Future<Result<HifzChange>> updateRecord(
    String recordId,
    HifzRecordUpdate body, {
    Set<HifzField> clear = const {},
  }) => guard(
    () async => HifzChange.fromJson(
      await _api.patch(
        '/hifz/$recordId',
        body: HifzPatch(body, clear: clear).toJson(),
      ),
    ),
  );

  @override
  Future<Result<HifzChange>> deleteRecord(String recordId) => guard(
    () async => HifzChange.fromJson(await _api.delete('/hifz/$recordId')),
  );
}
