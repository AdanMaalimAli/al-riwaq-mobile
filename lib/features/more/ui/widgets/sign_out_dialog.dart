import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// Asks before signing out; warns when [unsynced] items would be lost.
Future<bool> confirmSignOut(
  BuildContext context, {
  required int unsynced,
}) async {
  final l10n = context.l10n;
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(
        unsynced == 0 ? l10n.signOutTitle : l10n.signOutUnsyncedTitle,
      ),
      content: unsynced == 0 ? null : Text(l10n.signOutUnsynced(unsynced)),
      actions: [
        TextButton(
          key: const Key('sign-out-cancel'),
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(l10n.actionCancel),
        ),
        FilledButton(
          key: const Key('sign-out-confirm'),
          style: FilledButton.styleFrom(
            minimumSize: const Size(64, 48),
            backgroundColor: AppColors.dangerText,
          ),
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(unsynced == 0 ? l10n.signOut : l10n.signOutAnyway),
        ),
      ],
    ),
  );
  return confirmed ?? false;
}
