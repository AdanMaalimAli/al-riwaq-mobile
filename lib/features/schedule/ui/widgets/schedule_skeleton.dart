import 'package:al_riwaq/core/widgets/skeleton.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// Grey blocks in the shape of Schedule while a week loads.
class ScheduleSkeleton extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: context.l10n.scheduleLoading,
      container: true,
      child: ExcludeSemantics(
        child: ListView(
          key: const Key('schedule-skeleton'),
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),
          children: [
            const Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SkeletonBox(width: 120, height: 22),
                      SizedBox(height: 8),
                      SkeletonBox(width: 100, height: 12),
                    ],
                  ),
                ),
                SkeletonBox(height: 32, circle: true),
                SizedBox(width: 12),
                SkeletonBox(height: 32, circle: true),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                for (var i = 0; i < 7; i++)
                  const Expanded(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 2),
                      child: SkeletonBox(height: 66, radius: 12),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 24),
            const SkeletonBox(width: 180, height: 16),
            const SizedBox(height: 12),
            for (var i = 0; i < 3; i++) ...[
              const SkeletonBox(height: 72, radius: 14),
              const SizedBox(height: 10),
            ],
          ],
        ),
      ),
    );
  }
}
