import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/core/time/clock.dart';
import 'package:al_riwaq/core/time/markaz_time.dart';
import 'package:al_riwaq/features/chats/data/chat_repository.dart';
import 'package:al_riwaq/features/chats/providers/chat_live.dart';
import 'package:al_riwaq/features/chats/providers/chat_sync.dart';
import 'package:al_riwaq/features/chats/providers/chat_updates.dart';
import 'package:al_riwaq/features/me/data/me_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';

/// How far a message of the user's got.
enum DeliveryStatus {
  /// On this device only.
  pending,
  sent,

  /// Read by everyone else.
  read,
}

/// A row of the conversation.
sealed class ChatItem {
  const new();
}

/// Heading above the messages of a Markaz day.
final class ChatDay extends ChatItem {
  const new(this.date);

  final DateTime date;
}

final class ChatMessage extends ChatItem {
  const new({
    required this.id,
    required this.body,
    required this.deleted,
    required this.at,
    required this.sender,
    required this.status,
  });

  final String id;

  /// Null for a file without text, and once deleted.
  final String? body;
  final bool deleted;
  final DateTime at;

  /// Who wrote it, when to be named: others in a class chat.
  final UserSummary? sender;

  /// Null: someone else's.
  final DeliveryStatus? status;

  bool get mine => status != null;
}

class ConversationState {
  const new({
    required this.conversation,
    required this.timezone,
    required this.today,
    required this.items,
    required this.hasMore,
    required this.loadMoreFailed,
  });

  final Conversation conversation;
  final String timezone;

  /// Today's Markaz date.
  final DateTime today;

  /// Newest first; a day's heading comes after its messages (the list is
  /// built from the bottom up).
  final List<ChatItem> items;
  final bool hasMore;
  final bool loadMoreFailed;
}

class ConversationNotifier extends AsyncNotifier<ConversationState> {
  new(this.conversationId);

  final String conversationId;

  static const _defaultTimezone = 'Africa/Nairobi';

  /// Counts builds, so a page that arrives after a reload is dropped.
  int _generation = 0;
  bool _loadingMore = false;

  late MeResponse _me;
  late Conversation _conversation;
  var _fetched = const <Message>[];
  String? _nextCursor;

  @override
  Future<ConversationState> build() async {
    initTimeZones();
    final generation = ++_generation;
    _loadingMore = false;
    final meRepo = ref.watch(meRepositoryProvider);
    final repo = ref.watch(chatRepositoryProvider);
    final live = ref.read(chatLiveProvider.notifier);
    var opened = false;
    ref.onDispose(() {
      if (opened) live.close(conversationId);
    });
    void recompose() {
      final current = state.value;
      if (current != null && !state.isLoading) {
        state = AsyncData(_compose(loadMoreFailed: current.loadMoreFailed));
      }
    }

    ref
      ..listen(conversationUpdatesProvider, (_, _) => recompose())
      ..listen(messageUpdatesProvider, (_, _) => recompose())
      ..listen(chatSyncProvider, (_, _) => recompose());

    final (me, conversation, page) = await (
      meRepo.getMe(),
      repo.getConversation(conversationId),
      repo.listMessages(conversationId),
    ).wait;
    _me = me.getOrThrow();
    _conversation = conversation.getOrThrow();
    final first = page.getOrThrow();
    _fetched = first.items;
    _nextCursor = first.nextCursor;
    if (ref.mounted && generation == _generation) {
      opened = true;
      live.open(conversationId);
    }
    return _compose();
  }

  ConversationState _compose({bool loadMoreFailed = false}) {
    final conversation = newerConversation(
      _conversation,
      ref.read(conversationUpdatesProvider)[conversationId],
    );
    final timezone = _me.activeMarkaz?.timezone ?? _defaultTimezone;
    final messages = {
      for (final m in _fetched) m.id: m,
      for (final m
          in ref.read(messageUpdatesProvider)[conversationId] ??
              const <Message>[])
        m.id: m,
    }.values.toList()..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    final pending = ref
        .read(chatSyncProvider)
        .where((m) => m.conversationId == conversationId)
        .toList();
    final readUpTo = conversation.readUpTo;

    final newestFirst = [
      for (final m in pending.reversed)
        ChatMessage(
          id: m.key,
          body: m.body,
          deleted: false,
          at: m.queuedAt,
          sender: null,
          status: DeliveryStatus.pending,
        ),
      for (final m in messages)
        ChatMessage(
          id: m.id,
          body: m.body,
          deleted: m.deletedAt != null,
          at: m.createdAt,
          sender:
              m.senderId == _me.user.id ||
                  conversation.type == ConversationType.direct
              ? null
              : m.sender,
          status: m.senderId != _me.user.id
              ? null
              : readUpTo != null && !m.createdAt.isAfter(readUpTo)
              ? DeliveryStatus.read
              : DeliveryStatus.sent,
        ),
    ];

    final items = <ChatItem>[];
    DateTime? day;
    for (final m in newestFirst) {
      final date = markazDate(m.at, timezone);
      if (day != null && date != day) items.add(ChatDay(day));
      items.add(m);
      day = date;
    }
    // The oldest day may go on in the next page; its heading shows anyway
    // and moves up as pages load.
    if (day != null) items.add(ChatDay(day));

    return ConversationState(
      conversation: conversation,
      timezone: timezone,
      today: markazDate(ref.read(clockProvider)().toUtc(), timezone),
      items: items,
      hasMore: _nextCursor != null,
      loadMoreFailed: loadMoreFailed,
    );
  }

  /// Appends the next (older) page.
  Future<void> loadMore() async {
    if (!state.hasValue ||
        state.isLoading ||
        _loadingMore ||
        _nextCursor == null) {
      return;
    }
    _loadingMore = true;
    final generation = _generation;
    final result = await ref
        .read(chatRepositoryProvider)
        .listMessages(conversationId, cursor: _nextCursor);
    if (!ref.mounted || generation != _generation) return;
    _loadingMore = false;
    if (result case Ok(value: final page)) {
      _fetched = [..._fetched, ...page.items];
      _nextCursor = page.nextCursor;
    }
    state = AsyncData(_compose(loadMoreFailed: result is Err));
  }

  /// See [ChatSync.send].
  Future<Failure?> send(String text) =>
      ref.read(chatSyncProvider.notifier).send(conversationId, text);
}

final AsyncNotifierProviderFamily<
  ConversationNotifier,
  ConversationState,
  String
>
conversationProvider = AsyncNotifierProvider.autoDispose
    .family<ConversationNotifier, ConversationState, String>(
      ConversationNotifier.new,
    );
