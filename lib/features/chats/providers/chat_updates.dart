import 'package:al_riwaq/core/api/api_models.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Conversations that changed in this app run (a message, a read), by id.
/// The list and the open conversation lay them over what they fetched.
class ConversationUpdates extends Notifier<Map<String, Conversation>> {
  @override
  Map<String, Conversation> build() => const {};

  void put(Conversation c) => state = {...state, c.id: c};
}

final conversationUpdatesProvider =
    NotifierProvider<ConversationUpdates, Map<String, Conversation>>(
      ConversationUpdates.new,
    );

/// When [c] was last active: the order of the list.
DateTime activeAt(Conversation c) => c.lastMessageAt ?? c.createdAt;

/// [fetched], or its update unless what was fetched is newer.
Conversation newerConversation(Conversation fetched, Conversation? update) =>
    update == null || activeAt(fetched).isAfter(activeAt(update))
    ? fetched
    : update;

/// Messages sent or received in this app run, by conversation id.
class MessageUpdates extends Notifier<Map<String, List<Message>>> {
  @override
  Map<String, List<Message>> build() => const {};

  void add(Message m) {
    final known = state[m.conversationId] ?? const [];
    if (known.any((k) => k.id == m.id)) return;
    state = {
      ...state,
      m.conversationId: [...known, m],
    };
  }
}

final messageUpdatesProvider =
    NotifierProvider<MessageUpdates, Map<String, List<Message>>>(
      MessageUpdates.new,
    );
