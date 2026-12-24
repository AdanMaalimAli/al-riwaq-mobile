import 'dart:convert';

import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/local/app_database.dart';
import 'package:al_riwaq/features/assessments/data/drift_pending_assessment_store.dart';
import 'package:al_riwaq/features/assessments/domain/assessment_patch.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// An assessment saved while offline, waiting to be sent.
class PendingAssessment {
  const new({
    required this.key,
    required this.assessmentId,
    required this.bodyJson,
    required this.queuedAt,
  });

  /// A new one. [idempotencyKey] goes with the POST, so sending it twice
  /// records it once.
  factory create(
    String idempotencyKey,
    AssessmentCreate body, {
    required DateTime queuedAt,
  }) => PendingAssessment(
    key: idempotencyKey,
    assessmentId: null,
    bodyJson: jsonEncode(body.toJson()),
    queuedAt: queuedAt,
  );

  /// An edit; one entry per assessment.
  factory edit(
    String assessmentId,
    AssessmentPatch patch, {
    required DateTime queuedAt,
  }) => PendingAssessment(
    key: editKey(assessmentId),
    assessmentId: assessmentId,
    bodyJson: jsonEncode(patch.toJson()),
    queuedAt: queuedAt,
  );

  static String editKey(String assessmentId) => 'edit:$assessmentId';

  final String key;

  /// Null for a new assessment.
  final String? assessmentId;
  final String bodyJson;
  final DateTime queuedAt;

  Map<String, dynamic> get _json =>
      jsonDecode(bodyJson) as Map<String, dynamic>;

  AssessmentCreate get createBody => AssessmentCreate.fromJson(_json);

  AssessmentPatch get patch => AssessmentPatch.fromJson(_json);
}

abstract interface class PendingAssessmentStore {
  /// Oldest first.
  Future<List<PendingAssessment>> all();

  Future<PendingAssessment?> find(String key);

  /// Adds, or replaces the entry with the same key.
  Future<void> put(PendingAssessment pending);

  Future<void> remove(String key);
}

/// Kept in memory only: for tests.
class InMemoryPendingAssessmentStore implements PendingAssessmentStore {
  final _entries = <String, PendingAssessment>{};

  @override
  Future<List<PendingAssessment>> all() async => _entries.values.toList();

  @override
  Future<PendingAssessment?> find(String key) async => _entries[key];

  @override
  Future<void> put(PendingAssessment pending) async =>
      _entries[pending.key] = pending;

  @override
  Future<void> remove(String key) async => _entries.remove(key);
}

/// On the device: a drift (SQLite) table, so the queue survives restarts.
final pendingAssessmentStoreProvider = Provider<PendingAssessmentStore>(
  (ref) => DriftPendingAssessmentStore(ref.watch(appDatabaseProvider)),
);
