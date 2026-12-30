import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// The name of a tab at the top of its content, with the screen's own
/// actions on the same row.
class PageHeading extends StatelessWidget {
  const new(
    this.title, {
    this.subtitle,
    this.subtitleKey,
    this.actions = const [],
    super.key,
  });

  final String title;
  final String? subtitle;
  final Key? subtitleKey;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) => ConstrainedBox(
    constraints: const BoxConstraints(minHeight: 48),
    child: Row(
      children: [
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Semantics(
                header: true,
                child: Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.text,
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.4,
                  ),
                ),
              ),
              if (subtitle case final subtitle?)
                Text(
                  subtitle,
                  key: subtitleKey,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 13,
                  ),
                ),
            ],
          ),
        ),
        ...actions,
      ],
    ),
  );
}
