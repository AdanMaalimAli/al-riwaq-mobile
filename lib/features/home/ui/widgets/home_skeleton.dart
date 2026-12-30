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
          padding: EdgeInsets.zero,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SkeletonBox(width: 150, height: 14),
                  SizedBox(height: 8),
                  SkeletonBox(width: 250, height: 20),
                  SizedBox(height: 16),
                  SkeletonBox(height: 190, radius: 14),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Expanded(child: SkeletonBox(height: 112, radius: 14)),
                      SizedBox(width: 10),
                      Expanded(child: SkeletonBox(height: 112, radius: 14)),
                      SizedBox(width: 10),
                      Expanded(child: SkeletonBox(height: 112, radius: 14)),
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
          ],
        ),
      ),
    );
  }
}
