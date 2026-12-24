import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// Asks before leaving a screen with unsaved changes; true to leave.
Future<bool> confirmDiscard(
  BuildContext context, {
  required String body,
}) async {
  final l10n = context.l10n;
  final discard = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(l10n.attendanceDiscardTitle),
      content: Text(body),
      actions: [
        TextButton(
          key: const Key('discard-keep-editing'),
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(l10n.attendanceKeepEditing),
        ),
        FilledButton(
          key: const Key('discard-confirm'),
          style: FilledButton.styleFrom(
            minimumSize: const Size(64, 48),
            backgroundColor: AppColors.danger,
          ),
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(l10n.attendanceDiscard),
        ),
      ],
    ),
  );
  return discard ?? false;
}
