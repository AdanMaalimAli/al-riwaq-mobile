import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/hifz/data/mock_hifz_repository.dart';
import 'package:al_riwaq/features/hifz/domain/hifz_draft.dart';

/// The mock, where writing can be made to fail: [offline] fails it with
/// [NetworkFailure], [failure] with anything else.
class ControlledHifz extends MockHifzRepository {
  new(super.db) : super(latency: Duration.zero);

  bool offline = false;
  Failure? failure;

  /// Writes that reached the mock.
  final creates = <HifzRecordCreate>[];
  final patches = <Map<String, dynamic>>[];

  /// Cursors asked for by `listForStudent`.
  final cursors = <String?>[];

  Failure? get _failure => offline ? const NetworkFailure() : failure;

  @override
  Future<Result<HifzRecordPage>> listForStudent(
    String studentId, {
    HifzType? type,
    String? from,
    String? to,
    String? cursor,
    int limit = 20,
  }) async {
    cursors.add(cursor);
    return await super.listForStudent(
      studentId,
      type: type,
      from: from,
      to: to,
      cursor: cursor,
      limit: limit,
    );
  }

  @override
  Future<Result<HifzChange>> createRecord(
    String studentId,
    HifzRecordCreate body, {
    String? idempotencyKey,
  }) async {
    if (_failure case final f?) return Err(f);
    creates.add(body);
    return await super.createRecord(
      studentId,
      body,
      idempotencyKey: idempotencyKey,
    );
  }

  @override
  Future<Result<HifzChange>> updateRecord(
    String recordId,
    HifzRecordUpdate body, {
    Set<HifzField> clear = const {},
  }) async {
    if (_failure case final f?) return Err(f);
    patches.add(HifzPatch(body, clear: clear).toJson());
    return await super.updateRecord(recordId, body, clear: clear);
  }

  @override
  Future<Result<HifzChange>> deleteRecord(String recordId) async {
    if (_failure case final f?) return Err(f);
    return await super.deleteRecord(recordId);
  }
}
