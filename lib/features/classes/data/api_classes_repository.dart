import 'package:al_riwaq/core/api/api_client.dart';
import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/classes/data/classes_repository.dart';

class ApiClassesRepository implements ClassesRepository {
  const new(this._api);

  final ApiClient _api;

  @override
  Future<Result<ClassGroupPage>> listClasses({
    bool mine = false,
    bool? active,
    String? cursor,
    int limit = 20,
  }) => guard(
    () async => ClassGroupPage.fromJson(
      await _api.get(
        '/classes',
        query: {
          'mine': mine,
          'active': active,
          'cursor': cursor,
          'limit': limit,
        },
      ),
    ),
  );

  @override
  Future<Result<ClassGroupDetail>> getClass(String classGroupId) => guard(
    () async =>
        ClassGroupDetail.fromJson(await _api.get('/classes/$classGroupId')),
  );
}
