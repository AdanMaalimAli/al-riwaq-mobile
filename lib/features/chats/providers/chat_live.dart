import 'dart:async';

import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/chats/data/chat_repository.dart';
import 'package:al_riwaq/features/chats/providers/chat_updates.dart';
import 'package:al_riwaq/features/chats/providers/unread_chats.dart';
import 'package:al_riwaq/features/notifications/providers/unread_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Listens to `ChatRepository.events` for the whole app and passes them on
/// to the screens: new messages, conversations and the unread count. A
/// message in the conversation on screen is marked as read at once.
class ChatLive extends Notifier<void> {
  /// Conversations on screen.
  final _open = <String>[];

  /// Latest request per conversation: an older answer is dropped.
  final _requests = <String, int>{};

  @override
  void build() {
    final repo = ref.watch(chatRepositoryProvider);
    final subscription = repo.events.listen(_onEvent);
    final lifecycle = AppLifecycleListener(onResume: _onResume);
    ref.onDispose(() {
      unawaited(subscription.cancel());
      lifecycle.dispose();
    });
  }

  /// The conversation is on screen: read it, and what arrives from now on.
  void open(String conversationId) {
    _open.add(conversationId);
    unawaited(refresh(conversationId));
  }

  void close(String conversationId) => _open.remove(conversationId);

  /// Fetches the conversation again, marking it read if it is on screen.
  Future<void> refresh(String conversationId) async {
    final repo = ref.read(chatRepositoryProvider);
    final request = (_requests[conversationId] ?? 0) + 1;
    _requests[conversationId] = request;
    final reading = _open.contains(conversationId) && _appVisible;
    final result = reading
        ? await repo.markRead(conversationId)
        : await repo.getConversation(conversationId);
    if (!ref.mounted) return;
    // A failure leaves what is shown; the next event or resume tries again.
    if (result case Ok(:final value)
        when _requests[conversationId] == request) {
      ref.read(conversationUpdatesProvider.notifier).put(value);
    }
    // Messages have notifications too: reading them clears both.
    await (
      ref.read(unreadChatsProvider.notifier).refresh(),
      ref.read(unreadNotificationsProvider.notifier).refresh(),
    ).wait;
  }

  void _onEvent(ChatEvent event) {
    if (event is ChatMessageReceived) {
      ref.read(messageUpdatesProvider.notifier).add(event.message);
    }
    unawaited(refresh(event.conversationId));
  }

  void _onResume() {
    unawaited(ref.read(unreadChatsProvider.notifier).refresh());
    unawaited(ref.read(unreadNotificationsProvider.notifier).refresh());
    for (final id in _open.toSet()) {
      unawaited(refresh(id));
    }
  }

  static bool get _appVisible =>
      switch (WidgetsBinding.instance.lifecycleState) {
        null || AppLifecycleState.resumed => true,
        _ => false,
      };
}

final chatLiveProvider = NotifierProvider<ChatLive, void>(ChatLive.new);
