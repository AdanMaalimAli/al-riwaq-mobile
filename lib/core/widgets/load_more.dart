import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/widgets/skeleton.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// Last item of a lazily built list while more pages exist. The list builds
/// it only when it comes near the screen, and that loads the next page.
class LoadMore extends StatefulWidget {
  const new({
    required this.failed,
    required this.failedText,
    required this.onLoad,
    super.key,
  });

  /// The last try failed: show [failedText] and a retry button.
  final bool failed;
  final String failedText;
  final VoidCallback onLoad;

  @override
  State<LoadMore> createState() => _LoadMoreState();
}

class _LoadMoreState extends State<LoadMore> {
  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didUpdateWidget(LoadMore oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Still on screen after a page arrived: load the next one.
    _load();
  }

  void _load() {
    if (widget.failed) return;
    // Providers can't change during a build.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) widget.onLoad();
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.failed) return const SkeletonBox(height: 88, radius: 14);
    return Column(
      children: [
        Text(
          widget.failedText,
          textAlign: TextAlign.center,
          style: const TextStyle(color: AppColors.textSecondary, fontSize: 14),
        ),
        TextButton(
          key: const Key('load-more-retry'),
          onPressed: widget.onLoad,
          style: TextButton.styleFrom(minimumSize: const Size(44, 44)),
          child: Text(context.l10n.errorRetry),
        ),
      ],
    );
  }
}
