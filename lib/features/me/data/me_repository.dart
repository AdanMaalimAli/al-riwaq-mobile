import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/me/data/mock_me_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// `GET /me`.
abstract interface class MeRepository {
  Future<Result<MeResponse>> getMe();
}

final meRepositoryProvider = Provider<MeRepository>(
  (ref) => MockMeRepository(ref.watch(mockDbProvider)),
);
