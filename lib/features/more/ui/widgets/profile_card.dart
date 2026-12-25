import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/widgets/initials_avatar.dart';
import 'package:al_riwaq/l10n/bidi.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// Memberships this app has screens for (students and parents: phase 3).
List<Membership> _usable(MeResponse me) => [
  for (final m in me.memberships)
    if (m.active && (m.role == MemberRole.tutor || m.role == MemberRole.owner))
      m,
];

String _roleName(AppLocalizations l10n, MemberRole? role) =>
    role == MemberRole.owner ? l10n.moreOwner : l10n.moreTutor;

/// Initials, name and "Markaz · Tutor"; a switch button with more than one
/// membership.
class ProfileCard extends StatelessWidget {
  const new({required this.me, required this.onSwitch, super.key});

  final MeResponse me;
  final VoidCallback? onSwitch;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final user = me.user;
    return Card(
      key: const Key('more-profile'),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                InitialsAvatar(
                  firstName: user.firstName,
                  lastName: user.lastName,
                  size: 56,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        bidiText(
                          [user.firstName, user.lastName].nonNulls.join(' '),
                        ),
                        style: const TextStyle(
                          color: AppColors.text,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        l10n.join([
                          if (me.activeMarkaz case final markaz?)
                            bidiText(markaz.name),
                          _roleName(l10n, me.role),
                        ]),
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (_usable(me).length > 1) ...[
              const SizedBox(height: 14),
              OutlinedButton.icon(
                key: const Key('more-switch-markaz'),
                onPressed: onSwitch,
                icon: const Icon(Icons.swap_horiz),
                label: Text(l10n.moreSwitchMarkaz),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// The user's Markaz; returns the id of the one tapped.
Future<String?> showMarkazSheet(BuildContext context, MeResponse me) =>
    showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      backgroundColor: AppColors.surface,
      builder: (context) {
        final l10n = context.l10n;
        return SafeArea(
          child: ListView(
            key: const Key('markaz-sheet'),
            shrinkWrap: true,
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            children: [
              Text(
                l10n.moreSwitchMarkaz,
                style: const TextStyle(
                  color: AppColors.text,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              for (final m in _usable(me))
                ListTile(
                  key: Key('markaz-${m.markazId}'),
                  contentPadding: EdgeInsets.zero,
                  selected: m.markazId == me.activeMarkaz?.id,
                  title: Text(bidiText(m.markaz.name)),
                  subtitle: Text(_roleName(l10n, m.role)),
                  trailing: m.markazId == me.activeMarkaz?.id
                      ? const Icon(Icons.check, color: AppColors.emerald)
                      : null,
                  onTap: () => Navigator.of(context).pop(m.markazId),
                ),
            ],
          ),
        );
      },
    );
