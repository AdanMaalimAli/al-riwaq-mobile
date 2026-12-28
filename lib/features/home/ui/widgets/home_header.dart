import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/widgets/initials_avatar.dart';
import 'package:al_riwaq/l10n/bidi.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:al_riwaq/l10n/user_title.dart';
import 'package:material_ui/material_ui.dart';

/// Avatar, name and the notification bell, on dark green.
class HomeHeader extends StatelessWidget {
  const new({
    required this.overline,
    required this.firstName,
    required this.lastName,
    required this.title,
    required this.unread,
    required this.onNotifications,
    super.key,
  });

  /// Above the name: the greeting, or the Markaz for its owner.
  final String overline;
  final String? firstName;
  final String? lastName;
  final UserTitle? title;

  /// Unread notifications; a dot on the bell when there are any.
  final int unread;
  final VoidCallback onNotifications;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Row(
      children: [
        InitialsAvatar(firstName: firstName, lastName: lastName, onDark: true),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                overline,
                style: const TextStyle(
                  color: AppColors.goldLight,
                  fontSize: 13,
                ),
              ),
              Text(
                l10n.titledName(title, firstName ?? ''),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.3,
                ),
              ),
            ],
          ),
        ),
        Semantics(
          button: true,
          label: unread == 0
              ? l10n.homeNotifications
              : l10n.join([
                  l10n.homeNotifications,
                  l10n.notificationsUnread(unread),
                ]),
          child: Material(
            color: AppColors.emerald,
            shape: const CircleBorder(),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              key: const Key('home-bell'),
              onTap: onNotifications,
              child: SizedBox.square(
                dimension: 44,
                child: Center(
                  child: Badge(
                    key: const Key('home-bell-dot'),
                    isLabelVisible: unread > 0,
                    backgroundColor: AppColors.gold,
                    smallSize: 8,
                    child: const Icon(
                      Icons.notifications_none,
                      color: Colors.white,
                      size: 22,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
