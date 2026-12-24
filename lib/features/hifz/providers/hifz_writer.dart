import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/core/time/clock.dart';
import 'package:al_riwaq/features/hifz/data/hifz_repository.dart';
import 'package:al_riwaq/features/hifz/data/pending_hifz_store.dart';
import 'package:al_riwaq/features/hifz/domain/hifz_draft.dart';
import 'package:al_riwaq/features/hifz/providers/hifz_sync.dart';
import 'package:al_riwaq/features/hifz/providers/hifz_updates.dart';
import 'package:al_riwaq/features/students/providers/progress_updates.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// How a save or delete ended.
sealed class HifzWriteResult {
  const new();
}

/// The API has it.
final class HifzWritten extends HifzWriteResult {
  const new();
}

/// Offline: queued on the device, sent later by [HifzSync].
final class HifzQueued extends HifzWriteResult {
  const new();
}

/// Refused or failed; nothing changed.
final class HifzWriteFailed extends HifzWriteResult {
  const new(this.failure);

  final Failure failure;
}

/// Creates, edits and deletes Hifz records: sends the change or queues it,
/// then publishes it (and the new progress) to the screens.
class HifzWriter {
  new(this._ref);

  final Ref _ref;

  HifzRepository get _repo => _ref.read(hifzRepositoryProvider);
  PendingHifzStore get _store => _ref.read(pendingHifzStoreProvider);
  HifzSync get _sync => _ref.read(hifzSyncProvider.notifier);
  HifzUpdates get _updates => _ref.read(hifzUpdatesProvider.notifier);
  DateTime get _now => _ref.read(clockProvider)().toUtc();

  void _progress(HifzChange change) {
    if (change.progress case final p?) {
      _ref.read(progressUpdatesProvider.notifier).put(p);
    }
  }

  Future<HifzWriteResult> create(
    String studentId,
    HifzRecordCreate body, {
    required String idempotencyKey,
    required MeResponse me,
  }) async {
    final result = await _repo.createRecord(
      studentId,
      body,
      idempotencyKey: idempotencyKey,
    );
    switch (result) {
      case Ok(:final value):
        _updates.put(value.record);
        _progress(value);
        return const HifzWritten();
      case Err(failure: NetworkFailure()):
        final now = _now;
        await _store.put(
          PendingHifz.create(idempotencyKey, studentId, body, queuedAt: now),
        );
        // Shown until it is sent. Progress waits for the API.
        _updates.put(
          HifzRecord(
            id: pendingHifzId(idempotencyKey),
            markazId: me.activeMarkaz?.id ?? '',
            studentId: studentId,
            tutorId: me.user.id,
            date: body.date,
            type: body.type,
            surah: body.surah,
            ayahFrom: body.ayahFrom,
            ayahTo: body.ayahTo,
            mistakes: body.mistakes,
            quality: body.quality,
            notes: body.notes,
            createdAt: now,
            canEdit: false,
          ),
        );
        _sync.queued(idempotencyKey);
        return const HifzQueued();
      case Err(:final failure):
        return HifzWriteFailed(failure);
    }
  }

  /// [record] is what the form was opened with, queued edits included.
  Future<HifzWriteResult> update(HifzRecord record, HifzPatch changes) async {
    final key = PendingHifz.recordKey(record.id);
    // Anything still queued for it goes along, older changes first.
    final queued = await _store.find(key);
    final patch = queued?.operation == HifzOperation.update
        ? queued!.patch.merge(changes)
        : changes;
    if (patch.isEmpty) return const HifzWritten();
    final result = await _repo.updateRecord(
      record.id,
      patch.body,
      clear: patch.clear,
    );
    switch (result) {
      case Ok(:final value):
        await _store.remove(key);
        _sync.sent(key);
        _updates.put(value.record);
        _progress(value);
        return const HifzWritten();
      case Err(failure: NetworkFailure()):
        await _store.put(
          PendingHifz.update(record, patch, queuedAt: queued?.queuedAt ?? _now),
        );
        _updates.put(patch.applyTo(record));
        _sync.queued(key);
        return const HifzQueued();
      case Err(:final failure):
        return HifzWriteFailed(failure);
    }
  }

  Future<HifzWriteResult> delete(HifzRecord record) async {
    final key = PendingHifz.recordKey(record.id);
    final result = await _repo.deleteRecord(record.id);
    switch (result) {
      case Err(failure: NetworkFailure()):
        await _store.put(PendingHifz.delete(record, queuedAt: _now));
        _updates.markDeleted(record.id);
        _sync.queued(key);
        return const HifzQueued();
      // Not found: already deleted.
      case Ok() || Err(failure: NotFoundFailure()):
        await _store.remove(key);
        _sync.sent(key);
        _updates.markDeleted(record.id);
        if (result case Ok(:final value)) _progress(value);
        return const HifzWritten();
      case Err(:final failure):
        return HifzWriteFailed(failure);
    }
  }
}

final hifzWriterProvider = Provider<HifzWriter>(HifzWriter.new);
