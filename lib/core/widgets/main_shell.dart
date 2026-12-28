import 'package:al_riwaq/core/router/app_router.dart';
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
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const RestrictionBanner(),
          const Divider(height: 1),
          NavigationBar(
            selectedIndex: navigationShell.currentIndex,
            onDestinationSelected: _onTap,
            destinations: [
              NavigationDestination(
                icon: const Icon(Icons.home_outlined),
                selectedIcon: const Icon(Icons.home),
                label: context.l10n.tabHome,
              ),
              NavigationDestination(
                icon: const Icon(Icons.calendar_today_outlined),
                selectedIcon: const Icon(Icons.calendar_today),
                label: context.l10n.tabSchedule,
              ),
              NavigationDestination(
                icon: const Icon(Icons.people_outline),
                selectedIcon: const Icon(Icons.people),
                label: context.l10n.tabStudents,
              ),
              NavigationDestination(
                icon: UnreadBadge(
                  key: const Key('tab-chats-badge'),
                  count: unread,
                  child: const Icon(Icons.chat_bubble_outline),
                ),
                selectedIcon: UnreadBadge(
                  key: const Key('tab-chats-badge'),
                  count: unread,
                  child: const Icon(Icons.chat_bubble),
                ),
                label: context.l10n.tabChats,
              ),
              NavigationDestination(
                icon: const Icon(Icons.menu),
                selectedIcon: const Icon(Icons.menu_open),
                label: context.l10n.tabMore,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
