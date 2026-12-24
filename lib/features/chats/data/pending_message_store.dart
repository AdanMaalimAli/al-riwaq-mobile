import 'package:al_riwaq/core/data/local/app_database.dart';
import 'package:al_riwaq/features/chats/data/drift_pending_message_store.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// A message written on this device and not yet accepted by the API.
class PendingMessage {
  const new({
    required this.key,
    required this.conversationId,
    required this.body,
    required this.queuedAt,
  });

  /// Its idempotency key.
  final String key;
  final String conversationId;
  final String body;
  final DateTime queuedAt;
}

abstract interface class PendingMessageStore {
  /// In the order they were written.
  Future<List<PendingMessage>> all();

  Future<void> add(PendingMessage message);

  Future<void> remove(String key);
}

/// Kept in memory only: for tests.
class InMemoryPendingMessageStore implements PendingMessageStore {
  final _entries = <PendingMessage>[];

  @override
  Future<List<PendingMessage>> all() async => [..._entries];

  @override
  Future<void> add(PendingMessage message) async => _entries.add(message);

  @override
  Future<void> remove(String key) async =>
      _entries.removeWhere((m) => m.key == key);
}

/// On the device: a drift (SQLite) table, so messages survive restarts.
final pendingMessageStoreProvider = Provider<PendingMessageStore>(
  (ref) => DriftPendingMessageStore(ref.watch(appDatabaseProvider)),
);
