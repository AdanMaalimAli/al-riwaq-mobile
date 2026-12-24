import 'dart:async';

import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/core/time/clock.dart';
import 'package:al_riwaq/core/time/markaz_time.dart';
import 'package:al_riwaq/features/chats/data/chat_repository.dart';
import 'package:al_riwaq/features/chats/data/pending_message_store.dart';
import 'package:al_riwaq/features/chats/providers/chat_sync.dart';
import 'package:al_riwaq/features/chats/providers/chat_updates.dart';
import 'package:al_riwaq/features/me/data/me_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

typedef ChatsFilter = ({ConversationSegment segment, String query});

/// Segment and search text. Changing either reloads [conversationsProvider].
class ChatsFilterNotifier extends Notifier<ChatsFilter> {
  /// Wait for a pause in typing before asking the API.
  static const debounce = Duration(milliseconds: 300);

  Timer? _timer;

  @override
  ChatsFilter build() {
    ref.onDispose(() => _timer?.cancel());
    return (segment: ConversationSegment.parents, query: '');
  }

  void selectSegment(ConversationSegment segment) =>
      state = (segment: segment, query: state.query);

  void search(String text) {
    _timer?.cancel();
    _timer = Timer(debounce, () => _setQuery(text));
  }

  void clearSearch() {
    _timer?.cancel();
    _setQuery('');
  }

  void _setQuery(String text) =>
      state = (segment: state.segment, query: text.trim());
}

final chatsFilterProvider = NotifierProvider<ChatsFilterNotifier, ChatsFilter>(
  ChatsFilterNotifier.new,
);

/// One row of the list.
class ConversationRow {
  const new({required this.conversation, required this.pending});

  final Conversation conversation;

  /// The user's latest message, still waiting to be sent.
  final PendingMessage? pending;

  /// Null: no messages yet.
  DateTime? get lastAt => pending?.queuedAt ?? conversation.lastMessageAt;
}

class ConversationsState {
  const new({
    required this.rows,
    required this.me,
    required this.timezone,
    required this.today,
    required this.hasMore,
    required this.loadMoreFailed,
  });

  /// Latest first.
  final List<ConversationRow> rows;

  /// The signed-in user's id.
  final String me;
  final String timezone;

  /// Today's Markaz date.
  final DateTime today;
  final bool hasMore;
  final bool loadMoreFailed;
}

class ConversationsNotifier extends AsyncNotifier<ConversationsState> {
  static const _defaultTimezone = 'Africa/Nairobi';

  /// Counts builds, so a page that arrives after the filter changed or the
  /// list was refreshed is dropped.
  int _generation = 0;
  bool _loadingMore = false;

  late ChatsFilter _filter;
  late MeResponse _me;
  var _fetched = const <Conversation>[];
  String? _nextCursor;

  @override
  Future<ConversationsState> build() async {
    initTimeZones();
    _generation++;
    _loadingMore = false;
    final filter = _filter = ref.watch(chatsFilterProvider);
    final meRepo = ref.watch(meRepositoryProvider);
    final repo = ref.watch(chatRepositoryProvider);
    void recompose() {
      final current = state.value;
      if (current != null && !state.isLoading) {
        state = AsyncData(_compose(loadMoreFailed: current.loadMoreFailed));
      }
    }

    ref
      ..listen(conversationUpdatesProvider, (_, _) => recompose())
      ..listen(chatSyncProvider, (_, _) => recompose());

    final (me, page) = await (meRepo.getMe(), _fetch(repo, filter)).wait;
    _me = me.getOrThrow();
    final first = page.getOrThrow();
    _fetched = first.items;
    _nextCursor = first.nextCursor;
    return _compose();
  }

  ConversationsState _compose({bool loadMoreFailed = false}) {
    final updates = ref.read(conversationUpdatesProvider);
    final pending = {
      for (final m in ref.read(chatSyncProvider)) m.conversationId: m,
    };
    final byId = {
      for (final c in _fetched) c.id: newerConversation(c, updates[c.id]),
    };
    // Conversations that became active since: not while searching (the API
    // matches names), and not before the pages in between are loaded.
    final end = _nextCursor == null ? null : _fetched.lastOrNull;
    for (final c in updates.values) {
      if (c.segment == _filter.segment &&
          _filter.query.isEmpty &&
          (c.type != ConversationType.direct ||
              c.lastMessage != null ||
              pending.containsKey(c.id)) &&
          (end == null || !activeAt(c).isBefore(activeAt(end)))) {
        byId.putIfAbsent(c.id, () => c);
      }
    }
    final rows = [
      for (final c in byId.values)
        ConversationRow(conversation: c, pending: pending[c.id]),
    ];
    DateTime at(ConversationRow r) => r.lastAt ?? r.conversation.createdAt;
    rows.sort((a, b) => at(b).compareTo(at(a)));
    final timezone = _me.activeMarkaz?.timezone ?? _defaultTimezone;
    return ConversationsState(
      rows: rows,
      me: _me.user.id,
      timezone: timezone,
      today: markazDate(ref.read(clockProvider)().toUtc(), timezone),
      hasMore: _nextCursor != null,
      loadMoreFailed: loadMoreFailed,
    );
  }

  /// Appends the next page, if there is one and it isn't already loading.
  Future<void> loadMore() async {
    if (!state.hasValue ||
        state.isLoading ||
        _loadingMore ||
        _nextCursor == null) {
      return;
    }
    _loadingMore = true;
    final generation = _generation;
    final result = await _fetch(
      ref.read(chatRepositoryProvider),
      _filter,
      cursor: _nextCursor,
    );
    if (!ref.mounted || generation != _generation) return;
    _loadingMore = false;
    if (result case Ok(value: final page)) {
      _fetched = [..._fetched, ...page.items];
      _nextCursor = page.nextCursor;
    }
    state = AsyncData(_compose(loadMoreFailed: result is Err));
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
    try {
      await future;
    } on Object {
      // Shown by the error state.
    }
  }

  static Future<Result<ConversationPage>> _fetch(
    ChatRepository repo,
    ChatsFilter filter, {
    String? cursor,
  }) => repo.listConversations(
    filter.segment,
    q: filter.query.isEmpty ? null : filter.query,
    cursor: cursor,
  );
}

final conversationsProvider =
    AsyncNotifierProvider<ConversationsNotifier, ConversationsState>(
      ConversationsNotifier.new,
    );
