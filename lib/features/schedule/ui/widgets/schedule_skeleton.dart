import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/widgets/page_frame.dart';
import 'package:al_riwaq/core/widgets/skeleton.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// Grey blocks in the shape of Schedule while a week loads.
class ScheduleSkeleton extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return PageFrame(
      header: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          PageTitle(l10n.scheduleTitle, subtitle: ''),
          const SizedBox(height: 14),
          Row(
            children: [
              for (var i = 0; i < 7; i++)
                Expanded(
                  child: Container(
                    height: 66,
                    margin: const EdgeInsets.symmetric(horizontal: 2),
                    decoration: BoxDecoration(
                      color: AppColors.emerald,
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      child: Semantics(
        label: l10n.scheduleLoading,
        container: true,
        child: ExcludeSemantics(
          child: ListView(
            key: const Key('schedule-skeleton'),
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.all(16),
            children: [
              const SkeletonBox(width: 180, height: 16),
              const SizedBox(height: 12),
              for (var i = 0; i < 3; i++) ...[
                const SkeletonBox(height: 72, radius: 14),
                const SizedBox(height: 10),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
