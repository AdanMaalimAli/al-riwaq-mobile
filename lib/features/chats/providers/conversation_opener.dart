import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/chats/data/chat_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Opens (or creates) the direct conversation with someone.
class ConversationOpener {
  new(this._ref);

  final Ref _ref;
  bool _busy = false;

  /// Null while another one is opening, so a double tap opens one screen.
  Future<Result<Conversation>?> open(String userId) async {
    if (_busy) return null;
    _busy = true;
    try {
      return await _ref.read(chatRepositoryProvider).openConversation(userId);
    } finally {
      _busy = false;
    }
  }
}

final conversationOpenerProvider = Provider<ConversationOpener>(
  ConversationOpener.new,
);
