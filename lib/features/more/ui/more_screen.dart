import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/app_scope.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/core/router/app_router.dart';
import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/widgets/error_retry_view.dart';
import 'package:al_riwaq/core/widgets/page_frame.dart';
import 'package:al_riwaq/core/widgets/skeleton.dart';
import 'package:al_riwaq/features/auth/providers/session_controller.dart';
import 'package:al_riwaq/features/chats/ui/widgets/unread_badge.dart';
import 'package:al_riwaq/features/me/providers/me_provider.dart';
import 'package:al_riwaq/features/more/ui/widgets/menu_card.dart';
import 'package:al_riwaq/features/more/ui/widgets/profile_card.dart';
import 'package:al_riwaq/features/more/ui/widgets/sign_out_dialog.dart';
import 'package:al_riwaq/features/notifications/providers/unread_notifications.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Profile card, the menu, owner-only items and Sign out.
class MoreScreen extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<MoreScreen> createState() => _MoreScreenState();
}

class _MoreScreenState extends ConsumerState<MoreScreen> {
  /// Sending what is queued before signing out or switching.
  bool _busy = false;

  Future<int> _flush() async {
    setState(() => _busy = true);
    try {
      return await ref.read(sessionControllerProvider).flush();
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _signOut() async {
    final unsynced = await _flush();
    if (!mounted || !await confirmSignOut(context, unsynced: unsynced)) return;
    if (!mounted) return;
    final app = AppScope.of(context);
    await ref.read(sessionControllerProvider).signOut();
    app.restart();
  }

  Future<void> _switchMarkaz(MeResponse me) async {
    final id = await showMarkazSheet(context, me);
    if (id == null || id == me.activeMarkaz?.id || !mounted) return;
    final unsynced = await _flush();
    if (!mounted) return;
    if (unsynced > 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.moreSwitchBlocked(unsynced))),
      );
      return;
    }
    final app = AppScope.of(context);
    setState(() => _busy = true);
    final result = await ref.read(sessionControllerProvider).switchMarkaz(id);
    switch (result) {
      case Ok():
        app.restart();
      case Err(:final failure):
        if (!mounted) return;
        setState(() => _busy = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(failureMessage(context.l10n, failure))),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final me = ref.watch(meProvider);
    final unread = ref.watch(unreadNotificationsProvider).value ?? 0;
    void open(String route) => context.push(route);

    return Scaffold(
      appBar: AppBar(
        shape: PageHero.appBarShape,
        title: Text(l10n.moreTitle, style: const TextStyle(fontSize: 24)),
      ),
      body: ListView(
        key: const Key('more-content'),
        padding: EdgeInsets.zero,
        children: [
          PageHero(
            child: me.when(
              data: (me) => ProfileCard(
                me: me,
                onSwitch: _busy ? null : () => _switchMarkaz(me),
              ),
              loading: () => const SkeletonBox(height: 92, radius: 14),
              error: (error, _) => Card(
                child: ErrorRetryView(
                  error: error,
                  onRetry: () => ref.invalidate(meProvider),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
            child: Column(
              children: [
                MenuCard(
                  children: [
                    MenuRow(
                      key: const Key('more-classes'),
                      icon: Icons.menu_book_outlined,
                      label: l10n.moreMyClasses,
                      onTap: () => open(AppRoutes.myClasses),
                    ),
                    MenuRow(
                      key: const Key('more-library'),
                      icon: Icons.local_library_outlined,
                      label: l10n.moreLibrary,
                      onTap: () => open(AppRoutes.library),
                    ),
                    MenuRow(
                      key: const Key('more-notifications'),
                      icon: Icons.notifications_none,
                      label: l10n.homeNotifications,
                      badge: unread == 0
                          ? null
                          : UnreadBadge(
                              count: unread,
                              semanticsLabel: l10n.notificationsUnread(unread),
                            ),
                      onTap: () => open(AppRoutes.notifications),
                    ),
                    MenuRow(
                      key: const Key('more-settings'),
                      icon: Icons.settings_outlined,
                      label: l10n.moreSettings,
                      onTap: () => open(AppRoutes.settings),
                    ),
                    MenuRow(
                      key: const Key('more-help'),
                      icon: Icons.help_outline,
                      label: l10n.moreHelp,
                      onTap: () => open(AppRoutes.help),
                    ),
                  ],
                ),
                if (me.value?.role == MemberRole.owner) ...[
                  const SizedBox(height: 16),
                  MenuCard(
                    key: const Key('more-owner'),
                    children: [
                      MenuRow(
                        key: const Key('more-courses'),
                        icon: Icons.auto_stories_outlined,
                        label: l10n.ownerCourses,
                        onTap: () => open(AppRoutes.courses),
                      ),
                      MenuRow(
                        icon: Icons.credit_card,
                        label: l10n.moreSubscription,
                        note: l10n.comingSoon,
                      ),
                      MenuRow(
                        icon: Icons.bar_chart,
                        label: l10n.moreReports,
                        note: l10n.comingSoon,
                      ),
                      MenuRow(
                        icon: Icons.people_outline,
                        label: l10n.moreTutors,
                        note: l10n.comingSoon,
                      ),
                    ],
                  ),
                ],
                const SizedBox(height: 16),
                MenuCard(
                  children: [
                    MenuRow(
                      key: const Key('more-sign-out'),
                      icon: Icons.logout,
                      label: l10n.signOut,
                      color: AppColors.dangerText,
                      busy: _busy,
                      onTap: _busy ? null : _signOut,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
