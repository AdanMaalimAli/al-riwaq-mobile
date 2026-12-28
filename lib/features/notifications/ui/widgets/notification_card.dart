import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/widgets/motion.dart';
import 'package:al_riwaq/core/widgets/stat_tile.dart';
import 'package:al_riwaq/l10n/bidi.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:al_riwaq/l10n/short_time.dart';
import 'package:material_ui/material_ui.dart' hide Notification;

/// Unread: a gold tint, bold title and a dot.
class NotificationCard extends StatelessWidget {
  const new({
    required this.item,
    required this.timezone,
    required this.today,
    required this.onTap,
    super.key,
  });

  final Notification item;
  final String timezone;
  final DateTime today;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final unread = item.readAt == null;
    return Pressable(
      child: Card(
        clipBehavior: Clip.antiAlias,
        color: unread ? AppColors.goldTint : null,
        child: InkWell(
          key: Key('notification-${item.id}'),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconBadge(
                  icon: _icon(item.type),
                  highlighted: unread,
                  size: 38,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        bidiText(item.title),
                        style: TextStyle(
                          color: AppColors.text,
                          fontSize: 15,
                          fontWeight: unread
                              ? FontWeight.w700
                              : FontWeight.w500,
                        ),
                      ),
                      if (item.body case final body?)
                        Text(
                          bidiLines(body),
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 14,
                          ),
                        ),
                      const SizedBox(height: 4),
                      Text(
                        shortTimeLabel(
                          context,
                          item.createdAt,
                          timezone: timezone,
                          today: today,
                        ),
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                if (unread) ...[
                  const SizedBox(width: 8),
                  Semantics(
                    label: context.l10n.notificationUnread,
                    child: Container(
                      key: Key('notification-dot-${item.id}'),
                      margin: const EdgeInsets.only(top: 6),
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: AppColors.dangerText,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  static IconData _icon(String type) => switch (type) {
    'class.starting' => Icons.schedule,
    'class.cancelled' => Icons.event_busy_outlined,
    'message.new' => Icons.chat_bubble_outline,
    'student.joined' => Icons.person_add_alt,
    _ => Icons.notifications_none,
  };
}
