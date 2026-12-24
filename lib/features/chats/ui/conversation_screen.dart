import 'dart:async';

import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/time/markaz_time.dart';
import 'package:al_riwaq/core/time/time_format.dart';
import 'package:al_riwaq/core/widgets/empty_state.dart';
import 'package:al_riwaq/core/widgets/error_retry_view.dart';
import 'package:al_riwaq/core/widgets/load_more.dart';
import 'package:al_riwaq/core/widgets/skeleton.dart';
import 'package:al_riwaq/features/chats/providers/conversation_notifier.dart';
import 'package:al_riwaq/features/chats/ui/chat_labels.dart';
import 'package:al_riwaq/features/chats/ui/widgets/message_bubble.dart';
import 'package:al_riwaq/l10n/bidi.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// One conversation: messages by day, newest at the bottom, and the input.
class ConversationScreen extends ConsumerStatefulWidget {
  const new({required this.conversationId, super.key});

  final String conversationId;

  @override
  ConsumerState<ConversationScreen> createState() => _ConversationScreenState();
}

class _ConversationScreenState extends ConsumerState<ConversationScreen> {
  final _scroll = ScrollController();
  final _text = TextEditingController();

  @override
  void dispose() {
    _scroll.dispose();
    _text.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final text = _text.text.trim();
    if (text.isEmpty) return;
    final l10n = context.l10n;
    _text.clear();
    // The list is reversed: 0 is the bottom.
    if (_scroll.hasClients) _scroll.jumpTo(0);
    final failure = await ref
        .read(conversationProvider(widget.conversationId).notifier)
        .send(text);
    if (failure == null || !mounted) return;
    // Give the text back, unless the next message is being written.
    if (_text.text.isEmpty) _text.text = text;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            l10n.join([
              l10n.chatSendFailed,
              failureMessage(l10n, failure),
            ], separator: ' '),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final provider = conversationProvider(widget.conversationId);
    final chat = ref.watch(provider);
    final data = chat.hasError ? null : chat.value;
    return Scaffold(
      appBar: AppBar(
        title: data == null
            ? null
            : Text(
                conversationName(data.conversation),
                softWrap: true,
                overflow: TextOverflow.visible,
                style: const TextStyle(
                  color: AppColors.text,
                  fontSize: 17,
                  height: 1.2,
                  fontWeight: FontWeight.w700,
                ),
              ),
      ),
      body: SafeArea(
        top: false,
        child: chat.when(
          data: (state) => Column(
            children: [
              Expanded(
                child: _messages(state, ref.read(provider.notifier).loadMore),
              ),
              _InputBar(controller: _text, onSend: () => unawaited(_send())),
            ],
          ),
          loading: () => Semantics(
            label: context.l10n.chatsLoading,
            container: true,
            child: const Padding(
              padding: EdgeInsets.all(16),
              child: SkeletonBox(height: 240, radius: 14),
            ),
          ),
          error: (error, _) => ErrorRetryView(
            error: error,
            onRetry: () => ref.invalidate(provider),
          ),
        ),
      ),
    );
  }

  Widget _messages(ConversationState state, VoidCallback onLoadMore) {
    final l10n = context.l10n;
    if (state.items.isEmpty) {
      return ListView(
        padding: const EdgeInsets.all(16),
        children: [
          EmptyState(
            icon: Icons.chat_bubble_outline,
            label: l10n.chatsNoMessages,
          ),
        ],
      );
    }
    final locale = Localizations.localeOf(context).toLanguageTag();
    final times = MarkazTimeFormat(timezone: state.timezone, locale: locale);
    final dates = MarkazDateFormat(locale);
    return ListView.builder(
      key: const Key('chat-messages'),
      controller: _scroll,
      reverse: true,
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
      itemCount: state.items.length + (state.hasMore ? 1 : 0),
      itemBuilder: (context, i) {
        if (i == state.items.length) {
          return LoadMore(
            failed: state.loadMoreFailed,
            failedText: l10n.chatLoadMoreFailed,
            onLoad: onLoadMore,
          );
        }
        return switch (state.items[i]) {
          ChatDay(:final date) => Padding(
            padding: const EdgeInsets.only(top: 16, bottom: 8),
            child: Text(
              _dayLabel(l10n, dates, date, state.today),
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          final ChatMessage m => Padding(
            key: Key('chat-message-${m.id}'),
            padding: const EdgeInsets.only(top: 6),
            child: MessageBubble(message: m, timeFormat: times),
          ),
        };
      },
    );
  }

  static String _dayLabel(
    AppLocalizations l10n,
    MarkazDateFormat dates,
    DateTime date,
    DateTime today,
  ) {
    if (date == today) return l10n.hifzToday;
    if (date == addDays(today, -1)) return l10n.chatsYesterday;
    return date.year == today.year ? dates.day(date) : dates.shortDate(date);
  }
}

class _InputBar extends StatelessWidget {
  const new({required this.controller, required this.onSend});

  final TextEditingController controller;
  final VoidCallback onSend;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: TextField(
              key: const Key('chat-input'),
              controller: controller,
              minLines: 1,
              maxLines: 5,
              textCapitalization: TextCapitalization.sentences,
              // The API's limit.
              inputFormatters: [LengthLimitingTextInputFormatter(4000)],
              decoration: InputDecoration(hintText: l10n.chatInputHint),
            ),
          ),
          const SizedBox(width: 4),
          ValueListenableBuilder(
            valueListenable: controller,
            builder: (context, value, _) => IconButton(
              key: const Key('chat-send'),
              tooltip: l10n.chatSend,
              color: AppColors.emerald,
              constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
              icon: const Icon(Icons.send_outlined),
              onPressed: value.text.trim().isEmpty ? null : onSend,
            ),
          ),
        ],
      ),
    );
  }
}
