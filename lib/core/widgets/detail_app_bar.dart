import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// The top of a screen pushed over the tabs: a white back button, the title
/// (two lines at most) and the screen's [actions].
class DetailAppBar extends StatelessWidget implements PreferredSizeWidget {
  const new({this.title = '', this.field, this.actions, super.key});

  final String title;

  /// Instead of the title: the search field.
  final Widget? field;
  final List<Widget>? actions;

  static const _height = 64.0;

  @override
  Size get preferredSize => const Size.fromHeight(_height);

  @override
  Widget build(BuildContext context) {
    final canGoBack = ModalRoute.of(context)?.impliesAppBarDismissal ?? false;
    return AppBar(
      toolbarHeight: _height,
      automaticallyImplyLeading: false,
      // The touch target is 48, 2 wider than the button on each side.
      leadingWidth: 62,
      titleSpacing: canGoBack ? 10 : 16,
      leading: canGoBack
          ? Padding(
              padding: const EdgeInsetsDirectional.only(start: 14),
              child: Center(
                child: BackButton(
                  style: IconButton.styleFrom(
                    backgroundColor: AppColors.surface,
                    foregroundColor: AppColors.text,
                    fixedSize: const Size.square(44),
                    minimumSize: const Size.square(44),
                    padding: EdgeInsets.zero,
                    tapTargetSize: MaterialTapTargetSize.padded,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: const BorderSide(color: AppColors.border),
                    ),
                  ),
                ),
              ),
            )
          : null,
      title:
          field ??
          Text(
            title,
            maxLines: 2,
            softWrap: true,
            overflow: TextOverflow.ellipsis,
          ),
      actions: actions == null ? null : [...actions!, const SizedBox(width: 4)],
    );
  }
}
