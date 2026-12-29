import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/markaz/data/mock_markaz_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// `GET /markaz/dashboard`. Creating a Markaz is for the platform admin, who
/// does it on the web.
abstract interface class MarkazRepository {
  /// Numbers for the owner's home; 403 for anyone else.
  Future<Result<MarkazDashboard>> getDashboard();
}

final markazRepositoryProvider = Provider<MarkazRepository>(
  (ref) => MockMarkazRepository(ref.watch(mockDbProvider)),
);
