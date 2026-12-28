import 'package:al_riwaq/core/api/api_client.dart';
import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/markaz/data/markaz_repository.dart';

class ApiMarkazRepository implements MarkazRepository {
  const new(this._api);

  final ApiClient _api;

  @override
  Future<Result<MarkazDetail>> createMarkaz(
    MarkazCreate body, {
    required String idempotencyKey,
  }) => guard(
    () async => MarkazDetail.fromJson(
      await _api.post(
        '/markaz',
        body: body.toJson(),
        idempotencyKey: idempotencyKey,
      ),
    ),
  );

  @override
  Future<Result<MarkazDashboard>> getDashboard() => guard(
    () async => MarkazDashboard.fromJson(await _api.get('/markaz/dashboard')),
  );
}
