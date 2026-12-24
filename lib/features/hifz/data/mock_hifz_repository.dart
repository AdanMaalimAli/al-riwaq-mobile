import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/mock/mock_repository.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/core/quran/quran.dart';
import 'package:al_riwaq/core/time/markaz_time.dart';
import 'package:al_riwaq/features/hifz/data/hifz_repository.dart';
import 'package:al_riwaq/features/hifz/domain/hifz_draft.dart';
import 'package:al_riwaq/features/hifz/domain/hifz_rules.dart';

class MockHifzRepository extends MockRepository implements HifzRepository {
  new(this.db, {super.latency});

  final MockDb db;

  @override
  Future<Result<HifzRecordPage>> listForStudent(
    String studentId, {
    HifzType? type,
    String? from,
    String? to,
    String? cursor,
    int limit = 20,
  }) => run(() {
    if (!db.canAssess(studentId)) throw const NotFoundFailure();
    if (limit < 1 || limit > 100) {
      throw validationFailure('limit must be between 1 and 100');
    }
    final all = [
      for (final r in db.hifzRecords.values)
        if (r.studentId == studentId &&
            (type == null || r.type == type) &&
            (from == null || r.date.compareTo(from) >= 0) &&
            (to == null || r.date.compareTo(to) <= 0))
          r,
    ]..sort(compareHifz);
    // The cursor is the position of the last row sent, not an offset, so
    // rows added or deleted in between don't shift the next page.
    final rest = cursor == null
        ? all
        : all.where((r) => _position(r).compareTo(cursor) < 0).toList();
    final items = rest.take(limit).toList();
    return HifzRecordPage(
      items: items.map(_view).toList(),
      nextCursor: rest.length > items.length ? _position(items.last) : null,
    );
  });

  /// Sorts like [compareHifz], as text (newest is largest).
  static String _position(HifzRecord r) =>
      '${r.date}|${r.createdAt.toIso8601String()}|${r.id}';

  @override
  Future<Result<HifzRecordPage>> listForClass(
    String classGroupId, {
    required String date,
  }) => run(() {
    final group = db.classGroups[classGroupId];
    if (group == null || (!db.isOwner && group.tutorId != MockDb.tutorId)) {
      throw const NotFoundFailure();
    }
    final students = {
      for (final e in db.enrollmentsOf(classGroupId)) e.studentId,
    };
    final items = [
      for (final r in db.hifzRecords.values)
        if (r.date == date && students.contains(r.studentId)) _view(r),
    ]..sort(compareHifz);
    return HifzRecordPage(items: items, nextCursor: null);
  });

  @override
  Future<Result<HifzRecord>> getRecord(String recordId) =>
      run(() => _visible(recordId));

  @override
  Future<Result<HifzChange>> createRecord(
    String studentId,
    HifzRecordCreate body, {
    String? idempotencyKey,
  }) => run(() {
    if (!db.canAssess(studentId)) throw const NotFoundFailure();
    if (!db.canLogHifz(studentId)) throw const ForbiddenFailure();
    final repeat = db.idempotencyKeys[idempotencyKey];
    if (repeat != null) {
      return HifzChange(record: _view(db.hifzRecords[repeat]!), progress: null);
    }
    final record = HifzRecord(
      id: db.newId('hifz'),
      markazId: MockDb.markazId,
      studentId: studentId,
      tutorId: MockDb.tutorId,
      date: body.date,
      type: body.type,
      surah: body.surah,
      ayahFrom: body.ayahFrom,
      ayahTo: body.ayahTo,
      mistakes: body.mistakes,
      quality: body.quality,
      notes: body.notes,
      createdAt: db.clock(),
      canEdit: true,
    );
    _validate(record);
    db.hifzRecords[record.id] = record;
    if (idempotencyKey != null) db.idempotencyKeys[idempotencyKey] = record.id;
    return _change(record, isNew: record.type == HifzType.newPassage);
  });

  @override
  Future<Result<HifzChange>> updateRecord(
    String recordId,
    HifzRecordUpdate body, {
    Set<HifzField> clear = const {},
  }) => run(() {
    final before = _visible(recordId);
    if (!before.canEdit) throw const ForbiddenFailure();
    final after = HifzPatch(body, clear: clear).applyTo(before);
    _validate(after);
    db.hifzRecords[recordId] = after;
    return _change(
      after,
      isNew:
          before.type == HifzType.newPassage ||
          after.type == HifzType.newPassage,
    );
  });

  @override
  Future<Result<HifzChange>> deleteRecord(String recordId) => run(() {
    final record = _visible(recordId);
    if (!record.canEdit) throw const ForbiddenFailure();
    db.hifzRecords.remove(recordId);
    return _change(record, isNew: record.type == HifzType.newPassage);
  });

  /// Progress follows NEW records only.
  HifzChange _change(HifzRecord record, {required bool isNew}) => HifzChange(
    record: _view(record),
    progress: isNew ? db.refreshHifzProgress(record.studentId) : null,
  );

  HifzRecord _visible(String id) {
    final r = db.hifzRecords[id];
    if (r == null || !db.canAssess(r.studentId)) throw const NotFoundFailure();
    return _view(r);
  }

  /// [r] as the caller sees it.
  HifzRecord _view(HifzRecord r) => r.copyWith(
    canEdit: db.canLogHifz(r.studentId) && r.date.compareTo(_firstDay) >= 0,
  );

  String get _firstDay => isoDate(addDays(db.today, -hifzWindowDays));

  void _validate(HifzRecord r) {
    if (r.date.compareTo(_firstDay) < 0 ||
        r.date.compareTo(isoDate(db.today)) > 0) {
      throw validationFailure('date must be within the last 7 days');
    }
    if (r.surah < 1 || r.surah > 114) {
      throw validationFailure('surah must be 1–114');
    }
    if (checkAyahRange(r.surah, r.ayahFrom, r.ayahTo) !=
        (from: null, to: null)) {
      throw validationFailure('ayah range is not in the surah');
    }
    if ((r.mistakes ?? 0) < 0) {
      throw validationFailure('mistakes must be ≥ 0');
    }
  }
}
