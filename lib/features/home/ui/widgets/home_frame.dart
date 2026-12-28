import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// Both homes: a dark green [header] that stays, with the page under it.
class HomeFrame extends StatelessWidget {
  const new({required this.header, required this.child, super.key});

  final Widget header;
  final Widget child;

  @override
  Widget build(BuildContext context) => AnnotatedRegion<SystemUiOverlayStyle>(
    value: SystemUiOverlayStyle.light,
    child: Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ColoredBox(
            color: AppColors.deepGreen,
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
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

/// The end of the green area: what matters now, or only the rounded edge.
/// It scrolls with the page.
class HomeHero extends StatelessWidget {
  const new({this.child, super.key});

  final Widget? child;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: child == null
        ? const EdgeInsets.only(top: 14)
        : const EdgeInsets.fromLTRB(16, 6, 16, 20),
    decoration: const BoxDecoration(
      color: AppColors.deepGreen,
      borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
    ),
    child: child,
  );
}
