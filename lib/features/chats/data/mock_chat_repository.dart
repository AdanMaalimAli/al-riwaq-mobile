import 'dart:async';

import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_chats.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/mock/mock_repository.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/chats/data/chat_repository.dart';

/// Chats in memory. After a direct message the parent reads it ([readDelay])
/// and answers ([replyDelay]).
class MockChatRepository extends MockRepository implements ChatRepository {
  new(this.db, {super.latency, DateTime Function()? clock})
    : _clock = clock ?? db.clock;

  static const readDelay = Duration(milliseconds: 1500);
  static const replyDelay = Duration(seconds: 4);
  static const _replies = [
    'Wa alaykum as-salam, thank you Ustadh.',
    'Jazak Allahu khayran.',
    'In sha Allah, I will tell them.',
  ];

  final MockDb db;
  final DateTime Function() _clock;
  final _events = StreamController<ChatEvent>.broadcast();
  final _timers = <Timer>{};
  int _replyCount = 0;

  MockChats get _chats => db.chats;
  DateTime get _now => _clock().toUtc();

  @override
  Stream<ChatEvent> get events => _events.stream;

  void dispose() {
    for (final t in _timers) {
      t.cancel();
    }
    _timers.clear();
    unawaited(_events.close());
  }

  @override
  Future<Result<ConversationPage>> listConversations(
    ConversationSegment segment, {
    String? q,
    String? cursor,
    int limit = 20,
  }) => run(() {
    final query = q?.trim().toLowerCase() ?? '';
    final all = [
      for (final c in _chats.conversations.values)
        if (_chats.canSee(c) &&
            (c.type != ConversationType.direct || c.messages.isNotEmpty))
          if (_chats.view(c) case final v
              when v.segment == segment && _name(v).contains(query))
            v,
    ]..sort((a, b) => _position(b).compareTo(_position(a)));
    final page = _after(all, cursor, limit, _position);
    return ConversationPage(items: page.items, nextCursor: page.nextCursor);
  });

  static String _name(Conversation c) => [
    c.otherUser?.firstName,
    c.otherUser?.lastName,
    c.classGroup?.course.title,
    c.classGroup?.name,
  ].nonNulls.join(' ').toLowerCase();

  static String _position(Conversation c) =>
      '${(c.lastMessageAt ?? c.createdAt).toIso8601String()}|${c.id}';

  @override
  Future<Result<Conversation>> getConversation(String conversationId) =>
      run(() => _chats.view(_chats.visible(conversationId)));

  @override
  Future<Result<Conversation>> openConversation(String userId) =>
      run(() => _chats.view(_chats.openDirect(userId, at: _now)));

  @override
  Future<Result<MessagePage>> listMessages(
    String conversationId, {
    String? cursor,
    int limit = 30,
  }) => run(() {
    final all = _chats.visible(conversationId).messages.reversed.toList();
    final page = _after(all, cursor, limit, (m) => m.id);
    return MessagePage(items: page.items, nextCursor: page.nextCursor);
  });

  /// The page after the row at [cursor], so new rows at the top don't shift
  /// it. For conversations the cursor is a position, which may be gone.
  static MockPage<T> _after<T>(
    List<T> all,
    String? cursor,
    int limit,
    String Function(T) key,
  ) {
    if (limit < 1 || limit > 100) {
      throw validationFailure('limit must be between 1 and 100');
    }
    var start = 0;
    if (cursor != null) {
      final at = all.indexWhere((x) => key(x) == cursor);
      start = at >= 0
          ? at + 1
          : all.takeWhile((x) => key(x).compareTo(cursor) >= 0).length;
    }
    final items = all.skip(start).take(limit).toList();
    return (
      items: items,
      nextCursor: start + items.length < all.length ? key(items.last) : null,
    );
  }

  @override
  Future<Result<Message>> sendMessage(
    String conversationId,
    MessageCreate body, {
    required String idempotencyKey,
  }) => run(() {
    final c = _chats.visible(conversationId);
    final text = body.body.trim();
    if (text.isEmpty || text.length > 4000) {
      throw validationFailure('body must be 1–4000 characters');
    }
    final repeat = db.idempotencyKeys[idempotencyKey];
    if (repeat != null) return c.messages.firstWhere((m) => m.id == repeat);
    final message = _chats.add(c, MockDb.tutorId, text, at: _now);
    db.idempotencyKeys[idempotencyKey] = message.id;
    if (c.type == ConversationType.direct) _simulateAnswer(c);
    return message;
  });

  @override
  Future<Result<Conversation>> markRead(String conversationId) => run(() {
    final c = _chats.visible(conversationId);
    _chats.read(c, MockDb.tutorId);
    db.notifications.conversationRead(c.id);
    return _chats.view(c);
  });

  @override
  Future<Result<UnreadCount>> getUnreadCount() => run(() {
    final visible = _chats.conversations.values.where(_chats.canSee);
    return UnreadCount(
      count: visible.fold(0, (sum, c) => sum + _chats.unread(c)),
    );
  });

  /// Someone else writes, as if it came in over the socket.
  void receive(String conversationId, String senderId, String body) {
    final c = _chats.conversations[conversationId]!;
    final message = _chats.add(c, senderId, body, at: _now);
    db.notifications.messageArrived(message);
    _events.add(ChatMessageReceived(message));
  }

  void _simulateAnswer(MockConversation c) {
    final other = _chats.otherOf(c);
    _later(readDelay, () {
      _chats.read(c, other);
      _events.add(ChatConversationRead(c.id));
    });
    _later(
      replyDelay,
      () => receive(c.id, other, _replies[_replyCount++ % _replies.length]),
    );
  }

  void _later(Duration delay, void Function() action) {
    late final Timer timer;
    timer = Timer(delay, () {
      _timers.remove(timer);
      action();
    });
    _timers.add(timer);
  }
}
