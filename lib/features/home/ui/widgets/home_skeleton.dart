import 'package:al_riwaq/core/widgets/skeleton.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// Grey blocks in the shape of Home while it loads.
class HomeSkeleton extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: context.l10n.homeLoading,
      container: true,
      child: ExcludeSemantics(
        child: ListView(
          key: const Key('home-skeleton'),
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),
          children: [
            const Row(
              children: [
                SkeletonBox(height: 44, circle: true),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SkeletonBox(width: 110, height: 12),
                      SizedBox(height: 8),
                      SkeletonBox(width: 160, height: 18),
                    ],
                  ),
                ),
                SkeletonBox(height: 44, circle: true),
              ],
            ),
            const SizedBox(height: 16),
            const SkeletonBox(height: 168, radius: 14),
            const SizedBox(height: 16),
            const Row(
              children: [
                Expanded(child: SkeletonBox(height: 72, radius: 14)),
                SizedBox(width: 12),
                Expanded(child: SkeletonBox(height: 72, radius: 14)),
                SizedBox(width: 12),
                Expanded(child: SkeletonBox(height: 72, radius: 14)),
              ],
            ),
            const SizedBox(height: 24),
            const SkeletonBox(width: 140, height: 16),
            const SizedBox(height: 12),
            for (var i = 0; i < 3; i++) ...[
              const SkeletonBox(height: 56, radius: 14),
              const SizedBox(height: 8),
            ],
          ],
        ),
      ),
    );
  }
}
