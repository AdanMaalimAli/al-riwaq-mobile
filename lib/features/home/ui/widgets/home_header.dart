import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/widgets/initials_avatar.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:al_riwaq/l10n/user_title.dart';
import 'package:material_ui/material_ui.dart';

/// Avatar, greeting with the tutor's name, and the notification bell.
class HomeHeader extends StatelessWidget {
  const new({
    required this.firstName,
    required this.lastName,
    required this.title,
    super.key,
  });

  final String? firstName;
  final String? lastName;
  final UserTitle? title;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Row(
      children: [
        InitialsAvatar(firstName: firstName, lastName: lastName),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.homeGreeting,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 13,
                ),
              ),
              Text(
                l10n.titledName(title, firstName ?? ''),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: AppColors.text,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
        // Not tappable, and no unread dot, until notifications are built
        // (step 11).
        Semantics(
          label: l10n.homeNotifications,
          child: Container(
            key: const Key('home-bell'),
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.surface,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.border),
            ),
            child: const Icon(
              Icons.notifications_none,
              color: AppColors.text,
              size: 22,
            ),
          ),
        ),
      ],
    );
  }
}
