import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/local/app_database.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/chats/data/drift_pending_message_store.dart';
import 'package:al_riwaq/features/chats/data/mock_chat_repository.dart';
import 'package:al_riwaq/features/chats/data/pending_message_store.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/mock_data.dart';

void main() {
  late MockDb db;
  late MockChatRepository repo;

  setUp(() {
    db = seededDb();
    repo = MockChatRepository(db, latency: Duration.zero);
    addTearDown(repo.dispose);
  });

  void leaveAhmedsClasses(String studentId) {
    final ahmeds = {for (final g in db.classGroupsOf(MockDb.tutorId)) g.id};
    for (final (i, e) in db.enrollments.indexed) {
      if (e.studentId == studentId && ahmeds.contains(e.classGroupId)) {
        db.enrollments[i] = e.copyWith(active: false);
      }
    }
  }

  group('who a tutor may chat with', () {
    test('students in their classes and those parents', () async {
      for (final id in ['user_khadija', 'user_sahra_farah']) {
        final c = ok(await repo.openConversation(id));
        expect(c.otherUser!.id, id);
        // The same one the second time.
        expect(ok(await repo.openConversation(id)).id, c.id);
      }
    });

    test('nobody else: not a colleague, nor a former student', () async {
      final yusuf = ok(await repo.openConversation('user_yusuf'));
      final ali = ok(await repo.openConversation('user_ali_hassan'));
      leaveAhmedsClasses('user_yusuf');

      for (final id in ['user_omar', 'user_yusuf', 'user_ali_hassan', 'x']) {
        expect(
          err(await repo.openConversation(id)),
          isA<NotFoundFailure>(),
          reason: id,
        );
      }
      // Conversations from before are closed too.
      for (final c in [yusuf, ali]) {
        expect(err(await repo.getConversation(c.id)), isA<NotFoundFailure>());
        expect(err(await repo.listMessages(c.id)), isA<NotFoundFailure>());
        expect(
          err(
            await repo.sendMessage(
              c.id,
              MessageCreate(body: 'x'),
              idempotencyKey: 'k',
            ),
          ),
          isA<NotFoundFailure>(),
        );
      }
      final parents = ok(
        await repo.listConversations(ConversationSegment.parents),
      );
      expect(parents.items.map((c) => c.id), isNot(contains(ali.id)));
    });

    test('a class chat for each own class, not a colleague’s', () async {
      final groups = ok(
        await repo.listConversations(ConversationSegment.groups),
      );
      expect(groups.items.map((c) => c.classGroupId).toSet(), {
        'class_tajweed_a',
        'class_hifz_a',
        'class_hifz_b',
      });
      expect(
        err(await repo.getConversation('chat_class_hifz_c')),
        isA<NotFoundFailure>(),
      );
    });
  });

  test('reading lowers the unread count', () async {
    expect(ok(await repo.getUnreadCount()).count, 7);
    final c = ok(await repo.markRead('chat_user_ali_hassan'));
    expect(c.unreadCount, 0);
    expect(ok(await repo.getUnreadCount()).count, 5);
  });

  test('older messages page on, also after a new one', () async {
    const id = 'chat_user_ali_hassan';
    final all = ok(await repo.listMessages(id, limit: 100)).items
        .map((m) => m.id)
        .toList();
    final first = ok(await repo.listMessages(id, limit: 10));
    repo.receive(id, 'user_ali_hassan', 'New');
    final second = ok(
      await repo.listMessages(id, limit: 10, cursor: first.nextCursor),
    );
    expect(second.items.map((m) => m.id), all.sublist(10, 20));
  });

  test('the same key sends once', () async {
    const id = 'chat_user_yusuf';
    final body = MessageCreate(body: 'Hello');
    final a = ok(await repo.sendMessage(id, body, idempotencyKey: 'k'));
    final b = ok(await repo.sendMessage(id, body, idempotencyKey: 'k'));
    expect(b.id, a.id);
  });

  test('the drift queue keeps the order written', () async {
    final database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    final store = DriftPendingMessageStore(database);
    // Within one second, keys not in order.
    for (final key in ['b', 'c', 'a']) {
      await store.add(
        PendingMessage(
          key: key,
          conversationId: 'c1',
          body: 'Text $key',
          queuedAt: seedNow,
        ),
      );
    }
    expect((await store.all()).map((m) => m.key), ['b', 'c', 'a']);
    await store.remove('b');
    final left = await store.all();
    expect(left.first.body, 'Text c');
    expect(left.first.queuedAt, seedNow);
  });
}
