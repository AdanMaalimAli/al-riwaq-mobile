import 'package:al_riwaq/core/data/local/app_database.dart';
import 'package:al_riwaq/features/chats/data/pending_message_store.dart';
import 'package:drift/drift.dart';

/// [PendingMessageStore] in the app's SQLite database.
class DriftPendingMessageStore implements PendingMessageStore {
  new(this.db);

  final AppDatabase db;

  @override
  Future<List<PendingMessage>> all() async {
    // By row id, not time: drift keeps whole seconds, and two messages can
    // be written within one.
    final rows = await (db.select(
      db.pendingMessageRows,
    )..orderBy([(t) => OrderingTerm.asc(t.rowId)])).get();
    return [
      for (final r in rows)
        PendingMessage(
          key: r.key,
          conversationId: r.conversationId,
          body: r.body,
          queuedAt: r.queuedAt.toUtc(),
        ),
    ];
  }

  @override
  Future<void> add(PendingMessage message) => db
      .into(db.pendingMessageRows)
      .insert(
        PendingMessageRowsCompanion.insert(
          key: message.key,
          conversationId: message.conversationId,
          body: message.body,
          queuedAt: message.queuedAt,
        ),
      );

  @override
  Future<void> remove(String key) =>
      (db.delete(db.pendingMessageRows)..where((t) => t.key.equals(key))).go();
}
