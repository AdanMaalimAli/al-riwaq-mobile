import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/hifz/data/mock_hifz_repository.dart';
import 'package:al_riwaq/features/hifz/domain/hifz_draft.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// `GET/POST /students/:id/hifz`, `GET /classes/:id/hifz`,
/// `GET/PATCH/DELETE /hifz/:id`. Dates are Markaz days ("2026-12-14").
abstract interface class HifzRepository {
  /// Newest first; [from] and [to] are inclusive.
  Future<Result<HifzRecordPage>> listForStudent(
    String studentId, {
    HifzType? type,
    String? from,
    String? to,
    String? cursor,
    int limit = 20,
  });

  /// Everything logged for a class's students on [date].
  Future<Result<HifzRecordPage>> listForClass(
    String classGroupId, {
    required String date,
  });

  Future<Result<HifzRecord>> getRecord(String recordId);

  /// [idempotencyKey]: repeating a create with the same key logs it once.
  Future<Result<HifzChange>> createRecord(
    String studentId,
    HifzRecordCreate body, {
    String? idempotencyKey,
  });

  /// Changes the non-null fields of [body] and sets the [clear] ones to null.
  Future<Result<HifzChange>> updateRecord(
    String recordId,
    HifzRecordUpdate body, {
    Set<HifzField> clear,
  });

  Future<Result<HifzChange>> deleteRecord(String recordId);
}

final hifzRepositoryProvider = Provider<HifzRepository>(
  (ref) => MockHifzRepository(ref.watch(mockDbProvider)),
);
