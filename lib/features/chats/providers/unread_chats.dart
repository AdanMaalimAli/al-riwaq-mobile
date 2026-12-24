import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/chats/data/chat_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Unread messages in all conversations, for the Chats tab and Home's bell.
/// `ChatLive` refreshes it when something arrives or is read.
class UnreadChats extends AsyncNotifier<int> {
  int _request = 0;

  @override
  Future<int> build() async {
    final repo = ref.watch(chatRepositoryProvider);
    return (await repo.getUnreadCount()).getOrThrow().count;
  }

  /// Keeps the last count when it fails.
  Future<void> refresh() async {
    final request = ++_request;
    final result = await ref.read(chatRepositoryProvider).getUnreadCount();
    if (!ref.mounted || request != _request) return;
    if (result case Ok(:final value)) state = AsyncData(value.count);
  }
}

final unreadChatsProvider = AsyncNotifierProvider<UnreadChats, int>(
  UnreadChats.new,
);
