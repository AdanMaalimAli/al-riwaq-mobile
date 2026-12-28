import 'package:al_riwaq/core/widgets/page_frame.dart';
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
        child: PageFrame(
          rounded: false,
          header: const SizedBox(height: 48),
          child: ListView(
            key: const Key('home-skeleton'),
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            children: [
              const PageHero(child: SizedBox(height: 130)),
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
      ),
    );
  }
}
