import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/chats/data/chat_repository.dart';
import 'package:al_riwaq/features/library/data/library_repository.dart';
import 'package:al_riwaq/features/notifications/data/notifications_repository.dart';
import 'package:al_riwaq/features/support/data/support_repository.dart';

/// The areas the API doesn't have yet: lists are empty and writes fail, so
/// nothing looks saved that isn't. Each class goes once its API exists.
Future<Result<T>> _unavailable<T>() async =>
    const Err(ServerFailure(code: 'NOT_AVAILABLE_YET'));

class UnavailableChatRepository implements ChatRepository {
  const new();

  @override
  Stream<ChatEvent> get events => const Stream.empty();

  @override
  Future<Result<ConversationPage>> listConversations(
    ConversationSegment segment, {
    String? q,
    String? cursor,
    int limit = 20,
  }) async => Ok(ConversationPage(items: [], nextCursor: null));

  @override
  Future<Result<Conversation>> getConversation(String conversationId) =>
      _unavailable();

  @override
  Future<Result<Conversation>> openConversation(String userId) =>
      _unavailable();

  @override
  Future<Result<MessagePage>> listMessages(
    String conversationId, {
    String? cursor,
    int limit = 30,
  }) => _unavailable();

  @override
  Future<Result<Message>> sendMessage(
    String conversationId,
    MessageCreate body, {
    required String idempotencyKey,
  }) => _unavailable();

  @override
  Future<Result<Conversation>> markRead(String conversationId) =>
      _unavailable();

  @override
  Future<Result<UnreadCount>> getUnreadCount() async =>
      Ok(UnreadCount(count: 0));
}

class UnavailableNotificationsRepository implements NotificationsRepository {
  const new();

  @override
  Future<Result<NotificationPage>> listNotifications({
    String? cursor,
    int limit = 20,
  }) async => Ok(NotificationPage(items: [], nextCursor: null));

  @override
  Future<Result<UnreadCount>> getUnreadCount() async =>
      Ok(UnreadCount(count: 0));

  @override
  Future<Result<UnreadCount>> markRead({List<String>? ids}) => getUnreadCount();

  @override
  Future<Result<NotificationPreferencePage>> listPreferences() async =>
      Ok(NotificationPreferencePage(items: [], nextCursor: null));

  @override
  Future<Result<NotificationPreference>> setPreference(
    NotificationPreferenceUpdate body,
  ) => _unavailable();
}

class UnavailableLibraryRepository implements LibraryRepository {
  const new();

  @override
  Future<Result<LibraryItemPage>> listItems({
    LibraryItemType? type,
    String? cursor,
    int limit = 20,
  }) async => Ok(LibraryItemPage(items: [], nextCursor: null));

  @override
  Future<Result<LibraryItem>> getItem(String itemId) => _unavailable();
}

class UnavailableSupportRepository implements SupportRepository {
  const new();

  @override
  Future<Result<SupportTicket>> createTicket(SupportTicketCreate body) =>
      _unavailable();
}
