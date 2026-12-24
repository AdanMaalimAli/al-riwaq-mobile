import 'dart:convert';

import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/local/app_database.dart';
import 'package:al_riwaq/features/hifz/data/drift_pending_hifz_store.dart';
import 'package:al_riwaq/features/hifz/domain/hifz_draft.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum HifzOperation { create, update, delete }

/// A Hifz change made offline, waiting to be sent.
class PendingHifz {
  const new({
    required this.key,
    required this.operation,
    required this.studentId,
    required this.recordId,
    required this.bodyJson,
    required this.queuedAt,
  });

  factory create(
    String idempotencyKey,
    String studentId,
    HifzRecordCreate body, {
    required DateTime queuedAt,
  }) => PendingHifz(
    key: idempotencyKey,
    operation: HifzOperation.create,
    studentId: studentId,
    recordId: null,
    bodyJson: jsonEncode(body.toJson()),
    queuedAt: queuedAt,
  );

  factory update(
    HifzRecord record,
    HifzPatch patch, {
    required DateTime queuedAt,
  }) => PendingHifz(
    key: recordKey(record.id),
    operation: HifzOperation.update,
    studentId: record.studentId,
    recordId: record.id,
    bodyJson: jsonEncode(patch.toJson()),
    queuedAt: queuedAt,
  );

  factory delete(HifzRecord record, {required DateTime queuedAt}) =>
      PendingHifz(
        key: recordKey(record.id),
        operation: HifzOperation.delete,
        studentId: record.studentId,
        recordId: record.id,
        bodyJson: '{}',
        queuedAt: queuedAt,
      );

  /// One entry per saved record: a delete replaces a queued edit.
  static String recordKey(String recordId) => 'record:$recordId';

  /// The idempotency key of a new record, else [recordKey].
  final String key;
  final HifzOperation operation;
  final String studentId;

  /// Null for a new record.
  final String? recordId;
  final String bodyJson;
  final DateTime queuedAt;

  Map<String, dynamic> get _json =>
      jsonDecode(bodyJson) as Map<String, dynamic>;

  HifzRecordCreate get createBody => HifzRecordCreate.fromJson(_json);

  HifzPatch get patch => HifzPatch.fromJson(_json);

  bool sameAs(PendingHifz other) =>
      operation == other.operation && bodyJson == other.bodyJson;
}

abstract interface class PendingHifzStore {
  /// Oldest first.
  Future<List<PendingHifz>> all();

  Future<PendingHifz?> find(String key);

  /// Adds, or replaces the entry with the same key.
  Future<void> put(PendingHifz pending);

  Future<void> remove(String key);
}

/// Kept in memory only: for tests.
class InMemoryPendingHifzStore implements PendingHifzStore {
  final _entries = <String, PendingHifz>{};

  @override
  Future<List<PendingHifz>> all() async => _entries.values.toList();

  @override
  Future<PendingHifz?> find(String key) async => _entries[key];

  @override
  Future<void> put(PendingHifz pending) async =>
      _entries[pending.key] = pending;

  @override
  Future<void> remove(String key) async => _entries.remove(key);
}

/// On the device: a drift (SQLite) table, so the queue survives restarts.
final pendingHifzStoreProvider = Provider<PendingHifzStore>(
  (ref) => DriftPendingHifzStore(ref.watch(appDatabaseProvider)),
);
