import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/markaz/data/mock_markaz_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// `POST /markaz`, `GET /markaz/dashboard`.
abstract interface class MarkazRepository {
  /// Makes the user the OWNER of a new Markaz on a trial. Its id must then be
  /// made the active one (`SessionController.switchMarkaz`).
  ///
  /// [idempotencyKey]: a repeat with the same key returns the first Markaz.
  Future<Result<MarkazDetail>> createMarkaz(
    MarkazCreate body, {
    required String idempotencyKey,
  });

  /// Numbers for the owner's home; 403 for anyone else.
  Future<Result<MarkazDashboard>> getDashboard();
}

final markazRepositoryProvider = Provider<MarkazRepository>(
  (ref) => MockMarkazRepository(ref.watch(mockDbProvider)),
);
