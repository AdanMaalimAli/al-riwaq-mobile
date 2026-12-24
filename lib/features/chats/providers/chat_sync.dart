import 'dart:async';
import 'dart:math';

import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/core/observability/error_reporting.dart';
import 'package:al_riwaq/core/time/clock.dart';
import 'package:al_riwaq/features/chats/data/chat_repository.dart';
import 'package:al_riwaq/features/chats/data/pending_message_store.dart';
import 'package:al_riwaq/features/chats/providers/chat_live.dart';
import 'package:al_riwaq/features/chats/providers/chat_updates.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Sends messages. Every message goes through a queue on the device, one at
/// a time, so they arrive in the order written and none is lost offline.
/// State: the queue, shown with a clock until sent.
///
/// A network failure keeps the queue for the next try (every 30 s, on resume,
/// on start). Any other failure means the API refused that message.
class ChatSync extends Notifier<List<PendingMessage>> {
  static const retryEvery = Duration(seconds: 30);

  Timer? _timer;
  Future<void>? _running;

  /// Set when the queue grew during a run, so the run looks again.
  bool _again = false;

  /// Refused messages whose sender is waiting in [send].
  final _refused = <String, Failure>{};
  final _waiting = <String>{};

  @override
  List<PendingMessage> build() {
    final store = ref.watch(pendingMessageStoreProvider);
    ref.watch(chatRepositoryProvider);
    final lifecycle = AppLifecycleListener(onResume: () => unawaited(sync()));
    ref.onDispose(() {
      lifecycle.dispose();
      _timer?.cancel();
    });
    unawaited(_load(store));
    return const [];
  }

  /// Queues [text] and tries to send it. Returns the failure if the API
  /// refused it; null when it was sent or waits for a connection.
  Future<Failure?> send(String conversationId, String text) async {
    final message = PendingMessage(
      key: _newKey(),
      conversationId: conversationId,
      body: text,
      queuedAt: ref.read(clockProvider)().toUtc(),
    );
    state = [...state, message];
    _waiting.add(message.key);
    await ref.read(pendingMessageStoreProvider).add(message);
    if (!ref.mounted) return null;
    await sync();
    _waiting.remove(message.key);
    return _refused.remove(message.key);
  }

  /// Sends everything queued, oldest first. Concurrent calls share one run.
  Future<void> sync() {
    _again = true;
    return _running ??= _run();
  }

  Future<void> _run() async {
    try {
      while (_again && ref.mounted) {
        _again = false;
        if (!await _sendAll()) break;
      }
    } finally {
      _running = null;
      if (ref.mounted) _schedule();
    }
  }

  /// False when offline.
  Future<bool> _sendAll() async {
    final store = ref.read(pendingMessageStoreProvider);
    final repo = ref.read(chatRepositoryProvider);
    for (final pending in await store.all()) {
      if (!ref.mounted) return false;
      final result = await repo.sendMessage(
        pending.conversationId,
        MessageCreate(body: pending.body),
        idempotencyKey: pending.key,
      );
      if (result case Err(failure: NetworkFailure())) return false;
      await store.remove(pending.key);
      if (!ref.mounted) return false;
      switch (result) {
        case Ok(:final value):
          ref.read(messageUpdatesProvider.notifier).add(value);
          unawaited(
            ref.read(chatLiveProvider.notifier).refresh(value.conversationId),
          );
        case Err(:final failure):
          if (_waiting.contains(pending.key)) {
            _refused[pending.key] = failure;
          } else {
            await reportError(failure, StackTrace.current);
          }
      }
      if (!ref.mounted) return false;
      state = state.where((m) => m.key != pending.key).toList();
    }
    return true;
  }

  Future<void> _load(PendingMessageStore store) async {
    final stored = await store.all();
    if (!ref.mounted || stored.isEmpty) return;
    final known = {for (final m in stored) m.key};
    state = [...stored, ...state.where((m) => !known.contains(m.key))];
    await sync();
  }

  void _schedule() {
    _timer?.cancel();
    if (state.isEmpty) return;
    _timer = Timer(retryEvery, () => unawaited(sync()));
  }

  static String _newKey() {
    final random = Random.secure();
    return [
      for (var i = 0; i < 16; i++)
        random.nextInt(256).toRadixString(16).padLeft(2, '0'),
    ].join();
  }
}

final chatSyncProvider = NotifierProvider<ChatSync, List<PendingMessage>>(
  ChatSync.new,
);
