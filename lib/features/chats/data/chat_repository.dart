import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/core/time/clock.dart';
import 'package:al_riwaq/features/chats/data/mock_chat_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Something that happened in one of the user's conversations.
sealed class ChatEvent {
  const new();

  String get conversationId;
}

/// Socket.IO `message.new`: someone else wrote.
final class ChatMessageReceived extends ChatEvent {
  const new(this.message);

  final Message message;

  @override
  String get conversationId => message.conversationId;
}

/// Socket.IO `conversation.read`: the others have now read more.
final class ChatConversationRead extends ChatEvent {
  const new(this.conversationId);

  @override
  final String conversationId;
}

/// Conversations and messages over REST, and [events] in real time. The
/// Socket.IO version replaces the mock without changes elsewhere.
///
/// Whoever the user may not chat with answers `NotFoundFailure`.
abstract interface class ChatRepository {
  /// What others do, while connected; a broadcast stream. Not the user's own
  /// messages: those are the answer to [sendMessage].
  Stream<ChatEvent> get events;

  /// Latest first.
  Future<Result<ConversationPage>> listConversations(
    ConversationSegment segment, {
    String? q,
    String? cursor,
    int limit = 20,
  });

  Future<Result<Conversation>> getConversation(String conversationId);

  /// The direct conversation with a parent, created if needed. Students are
  /// refused (`NotFoundFailure`): they are reached in class group chats only.
  Future<Result<Conversation>> openConversation(String userId);

  /// Newest first.
  Future<Result<MessagePage>> listMessages(
    String conversationId, {
    String? cursor,
    int limit = 30,
  });

  /// [idempotencyKey]: repeating a send with the same key sends it once.
  Future<Result<Message>> sendMessage(
    String conversationId,
    MessageCreate body, {
    required String idempotencyKey,
  });

  /// The conversation, with nothing unread.
  Future<Result<Conversation>> markRead(String conversationId);

  /// Unread messages in all conversations.
  Future<Result<UnreadCount>> getUnreadCount();
}

final chatRepositoryProvider = Provider<ChatRepository>((ref) {
  final repo = MockChatRepository(
    ref.watch(mockDbProvider),
    clock: ref.watch(clockProvider),
  );
  ref.onDispose(repo.dispose);
  return repo;
});
