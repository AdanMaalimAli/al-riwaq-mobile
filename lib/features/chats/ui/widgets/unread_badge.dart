import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// Number of unread messages, on the corner of [child] or alone. Nothing
/// for 0; "99+" above 99.
class UnreadBadge extends StatelessWidget {
  const new({required this.count, this.semanticsLabel, this.child, super.key});

  final int count;

  /// Default: "N unread messages".
  final String? semanticsLabel;
  final Widget? child;

  @override
  Widget build(BuildContext context) => Badge(
    isLabelVisible: count > 0,
    backgroundColor: AppColors.dangerText,
    textColor: AppColors.surface,
    label: Text(
      count > 99 ? '99+' : '$count',
      semanticsLabel: semanticsLabel ?? context.l10n.chatsUnread(count),
    ),
    child: child,
  );
}
