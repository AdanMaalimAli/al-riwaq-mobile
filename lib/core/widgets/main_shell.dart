import 'package:al_riwaq/core/router/app_router.dart';
import 'package:al_riwaq/core/widgets/notch_tab_bar.dart';
import 'package:al_riwaq/features/chats/providers/unread_chats.dart';
import 'package:al_riwaq/features/chats/ui/widgets/unread_badge.dart';
import 'package:al_riwaq/features/me/providers/me_provider.dart';
import 'package:al_riwaq/features/me/ui/restriction_banner.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Bottom tab bar wrapped around the five tutor tabs, with the number of
/// unread messages on Chats.
class MainShell extends ConsumerWidget {
  const new({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  void _onTap(int index) {
    // Tapping the active tab again returns it to its first screen.
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final unread = ref.watch(unreadChatsProvider).value ?? 0;
    // The token's Markaz isn't theirs any more (they were removed from it, or
    // it was deleted): choose another or create one.
    ref.listen(meProvider, (_, me) {
      if (me.value case final me? when me.activeMarkaz == null) {
        context.go(AppRoutes.start);
      }
    });
    final hasBanner = ref.watch(meProvider).value?.restriction != null;
    return Scaffold(
      // The page ends at the bar, behind the raised circle. A banner covers
      // that strip, so then it ends above the banner.
      extendBody: true,
      body: Builder(
        builder: (context) => Padding(
          padding: EdgeInsets.only(
            bottom:
                MediaQuery.paddingOf(context).bottom -
                (hasBanner ? 0 : NotchTabBar.rise),
          ),
          child: MediaQuery.removePadding(
            context: context,
            removeBottom: true,
            child: navigationShell,
          ),
        ),
      ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const RestrictionBanner(),
          NotchTabBar(
            selectedIndex: navigationShell.currentIndex,
            onSelected: _onTap,
            tabs: [
              (
                icon: Icons.home_outlined,
                selectedIcon: Icons.home,
                label: context.l10n.tabHome,
                badge: null,
              ),
              (
                icon: Icons.calendar_today_outlined,
                selectedIcon: Icons.calendar_today,
                label: context.l10n.tabSchedule,
                badge: null,
              ),
              (
                icon: Icons.people_outline,
                selectedIcon: Icons.people,
                label: context.l10n.tabStudents,
                badge: null,
              ),
              (
                icon: Icons.chat_bubble_outline,
                selectedIcon: Icons.chat_bubble,
                label: context.l10n.tabChats,
                badge: (icon) => UnreadBadge(
                  key: const Key('tab-chats-badge'),
                  count: unread,
                  child: icon,
                ),
              ),
              (
                icon: Icons.menu,
                selectedIcon: Icons.menu_open,
                label: context.l10n.tabMore,
                badge: null,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
