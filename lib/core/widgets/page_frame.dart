import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// A tab: a dark green [header] that stays, with the page under it.
class PageFrame extends StatelessWidget {
  const new({
    required this.header,
    required this.child,
    this.rounded = true,
    super.key,
  });

  final Widget header;
  final Widget child;

  /// False when [child] starts with a [PageHero], which has the rounded edge.
  final bool rounded;

  @override
  Widget build(BuildContext context) => AnnotatedRegion<SystemUiOverlayStyle>(
    value: SystemUiOverlayStyle.light,
    child: Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              color: AppColors.deepGreen,
              borderRadius: rounded ? pageEdge : null,
              // Reaches under the hero: where they meet between two pixels,
              // the page would show through as a thin line.
              boxShadow: rounded
                  ? null
                  : const [
                      BoxShadow(
                        color: AppColors.deepGreen,
                        offset: Offset(0, 1),
                      ),
                    ],
            ),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: EdgeInsets.fromLTRB(16, 12, 16, rounded ? 18 : 14),
                child: header,
              ),
            ),
          ),
          Expanded(child: child),
        ],
      ),
    ),
  );
}

/// The rounded lower edge of every dark green header.
const pageEdge = BorderRadius.vertical(bottom: Radius.circular(24));

/// The end of the green area: what matters now, or only the rounded edge.
/// It scrolls with the page.
class PageHero extends StatelessWidget {
  const new({this.child, super.key});

  final Widget? child;

  /// `AppBar.shape` above a hero: square, and a pixel over it, so the two
  /// join without a line between them.
  static const appBarShape = RoundedRectangleBorder(
    side: BorderSide(
      color: AppColors.deepGreen,
      strokeAlign: BorderSide.strokeAlignOutside,
    ),
  );

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: child == null
        ? const EdgeInsets.only(top: 14)
        : const EdgeInsets.fromLTRB(16, 6, 16, 20),
    decoration: const BoxDecoration(
      color: AppColors.deepGreen,
      borderRadius: pageEdge,
    ),
    child: child,
  );
}

/// The title of a tab with the line under it, on dark green.
class PageTitle extends StatelessWidget {
  const new(this.title, {this.subtitle, this.subtitleKey, super.key});

  final String title;
  final String? subtitle;
  final Key? subtitleKey;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Semantics(
        header: true,
        child: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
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
          style: const TextStyle(color: AppColors.goldLight, fontSize: 13),
        ),
    ],
  );
}
