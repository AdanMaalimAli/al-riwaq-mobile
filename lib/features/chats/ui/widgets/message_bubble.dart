import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/time/time_format.dart';
import 'package:al_riwaq/features/chats/providers/conversation_notifier.dart';
import 'package:al_riwaq/features/chats/ui/chat_labels.dart';
import 'package:al_riwaq/features/students/domain/student_list_item.dart';
import 'package:al_riwaq/l10n/bidi.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// One message: the user's at the end in emerald, others' at the start.
class MessageBubble extends StatelessWidget {
  const new({required this.message, required this.timeFormat, super.key});

  final ChatMessage message;
  final MarkazTimeFormat timeFormat;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final m = message;
    final mine = m.mine;
    final quiet = mine ? AppColors.goldLight : AppColors.textSecondary;
    final placeholder = m.deleted || m.body == null;
    return Align(
      alignment: mine
          ? AlignmentDirectional.centerEnd
          : AlignmentDirectional.centerStart,
      child: FractionallySizedBox(
        widthFactor: 0.8,
        child: Align(
          alignment: mine
              ? AlignmentDirectional.centerEnd
              : AlignmentDirectional.centerStart,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: mine ? AppColors.emerald : AppColors.surface,
              borderRadius: BorderRadius.circular(14),
              border: mine ? null : Border.all(color: AppColors.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (m.sender case final sender?)
                  Text(
                    bidiText(personName(sender.firstName, sender.lastName)),
                    style: const TextStyle(
                      color: AppColors.emerald,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                Text(
                  messageText(l10n, body: m.body, deleted: m.deleted),
                  style: TextStyle(
                    color: placeholder
                        ? quiet
                        : mine
                        ? AppColors.surface
                        : AppColors.text,
                    fontSize: 15,
                    height: 1.35,
                  ),
                ),
                const SizedBox(height: 2),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      timeFormat.time(m.at),
                      style: TextStyle(color: quiet, fontSize: 11),
                    ),
                    if (m.status case final status?) ...[
                      const SizedBox(width: 4),
                      DeliveryIcon(
                        key: Key('chat-status-${status.name}'),
                        status: status,
                        color: status == DeliveryStatus.read
                            ? AppColors.gold
                            : quiet,
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
