import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/time/markaz_time.dart';
import 'package:al_riwaq/core/time/time_format.dart';
import 'package:al_riwaq/core/widgets/initials_avatar.dart';
import 'package:al_riwaq/features/chats/providers/conversation_notifier.dart';
import 'package:al_riwaq/features/chats/providers/conversations_notifier.dart';
import 'package:al_riwaq/features/chats/ui/chat_labels.dart';
import 'package:al_riwaq/features/chats/ui/widgets/unread_badge.dart';
import 'package:al_riwaq/l10n/bidi.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// Initials, name, last message, time and unread badge.
class ConversationCard extends StatelessWidget {
  const new({
    required this.row,
    required this.state,
    required this.onTap,
    super.key,
  });

  final ConversationRow row;
  final ConversationsState state;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = row.conversation;
    final unread = c.unreadCount;
    final at = row.lastAt;
    const secondary = TextStyle(color: AppColors.textSecondary, fontSize: 13);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              InitialsAvatar(
                firstName: c.classGroup?.course.title ?? c.otherUser?.firstName,
                lastName: c.classGroup?.name ?? c.otherUser?.lastName,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      conversationName(c),
                      style: const TextStyle(
                        color: AppColors.text,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        if (row.pending != null) ...[
                          const DeliveryIcon(
                            status: DeliveryStatus.pending,
                            color: AppColors.textSecondary,
                          ),
                          const SizedBox(width: 4),
                        ],
                        Expanded(
                          // A preview of someone's text, so it may be cut.
                          child: Text(
                            _preview(context),
                            key: Key('chat-preview-${c.id}'),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: unread == 0
                                ? secondary
                                : secondary.copyWith(
                                    color: AppColors.text,
                                    fontWeight: FontWeight.w600,
                                  ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  if (at != null)
                    Text(
                      _time(context, at),
                      style: secondary.copyWith(fontSize: 12),
                    ),
                  if (unread > 0) ...[
                    const SizedBox(height: 6),
                    UnreadBadge(key: Key('chat-unread-${c.id}'), count: unread),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// "You: …", the writer's first name in a class chat, or the text alone.
  String _preview(BuildContext context) {
    final l10n = context.l10n;
    final last = row.conversation.lastMessage;
    if (row.pending case final pending?) {
      return l10n.chatPreview(l10n.chatYou, _oneLine(pending.body));
    }
    if (last == null) return l10n.chatsNoMessages;
    final text = _oneLine(
      messageText(l10n, body: last.body, deleted: last.deletedAt != null),
    );
    if (last.senderId == state.me) return l10n.chatPreview(l10n.chatYou, text);
    return row.conversation.classGroup == null
        ? text
        : l10n.chatPreview(bidiText(last.sender.firstName ?? ''), text);
  }

  static String _oneLine(String text) =>
      bidiText(stripBidiMarks(text).replaceAll(RegExp(r'\s+'), ' ').trim());

  /// The time today, "Yesterday", else the date.
  String _time(BuildContext context, DateTime at) {
    final locale = Localizations.localeOf(context).toLanguageTag();
    final date = markazDate(at, state.timezone);
    if (date == state.today) {
      return MarkazTimeFormat(
        timezone: state.timezone,
        locale: locale,
      ).time(at);
    }
    if (date == addDays(state.today, -1)) return context.l10n.chatsYesterday;
    final format = MarkazDateFormat(locale);
    return date.year == state.today.year
        ? format.dayMonth(date)
        : format.shortDate(date);
  }
}
