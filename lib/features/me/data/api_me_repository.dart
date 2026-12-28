import 'package:al_riwaq/core/api/api_client.dart';
import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/me/data/me_repository.dart';

class ApiMeRepository implements MeRepository {
  const new(this._api);

  final ApiClient _api;

  @override
  Future<Result<MeResponse>> getMe() =>
      guard(() async => MeResponse.fromJson(await _api.get('/me')));
}
