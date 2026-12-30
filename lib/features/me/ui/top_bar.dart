import 'package:al_riwaq/core/config/app_config.dart';
import 'package:al_riwaq/core/router/app_router.dart';
import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/widgets/initials_avatar.dart';
import 'package:al_riwaq/core/widgets/status_banner.dart';
import 'package:al_riwaq/features/assessments/providers/assessment_sync.dart';
import 'package:al_riwaq/features/attendance/providers/attendance_sync.dart';
import 'package:al_riwaq/features/hifz/providers/hifz_sync.dart';
import 'package:al_riwaq/features/me/domain/usable_memberships.dart';
import 'package:al_riwaq/features/me/providers/me_provider.dart';
import 'package:al_riwaq/features/me/providers/offline.dart';
import 'package:al_riwaq/features/me/ui/restriction_banner.dart';
import 'package:al_riwaq/features/more/ui/switch_markaz.dart';
import 'package:al_riwaq/features/notifications/providers/unread_notifications.dart';
import 'package:al_riwaq/l10n/bidi.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// The top of every tab: the Markaz on the left; search, notifications and
/// the user on the right; then the banners.
class TopBar extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final user = ref.watch(meProvider).value?.user;
    final unread = ref.watch(unreadNotificationsProvider).value ?? 0;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          // The avatar is 40 in a target of 48: 12 + 4 is the page's 16.
          padding: const EdgeInsetsDirectional.fromSTEB(16, 4, 12, 4),
          child: Row(
            children: [
              const Expanded(child: _Markaz()),
              IconButton(
                key: const Key('top-search'),
                tooltip: l10n.search,
                constraints: _target,
                color: AppColors.text,
                onPressed: () => context.push(AppRoutes.search),
                icon: const Icon(Icons.search),
              ),
              IconButton(
                key: const Key('home-bell'),
                tooltip: unread == 0
                    ? l10n.homeNotifications
                    : l10n.join([
                        l10n.homeNotifications,
                        l10n.notificationsUnread(unread),
                      ]),
                constraints: _target,
                color: AppColors.text,
                onPressed: () => context.push(AppRoutes.notifications),
                icon: Badge(
                  key: const Key('home-bell-dot'),
                  isLabelVisible: unread > 0,
                  backgroundColor: AppColors.danger,
                  smallSize: 8,
                  child: const Icon(Icons.notifications_none),
                ),
              ),
              IconButton(
                key: const Key('top-avatar'),
                tooltip: l10n.profile,
                constraints: _target,
                padding: const EdgeInsets.all(4),
                onPressed: () => context.go(AppRoutes.more),
                icon: _Picture(
                  url: user?.imageUrl,
                  shape: const CircleBorder(),
                  fallback: InitialsAvatar(
                    firstName: user?.firstName,
                    lastName: user?.lastName,
                    size: 40,
                  ),
                ),
              ),
            ],
          ),
        ),
        const _Banners(),
      ],
    );
  }

  static const _target = BoxConstraints.tightFor(width: 48, height: 48);
}

/// Badge, name and, outside production, the environment. Opens the switcher
/// when there is another Markaz to go to.
class _Markaz extends ConsumerWidget {
  const new();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final me = ref.watch(meProvider).value;
    final markaz = me?.activeMarkaz;
    if (me == null || markaz == null) return const SizedBox(height: 48);
    final canSwitch = usableMemberships(me).length > 1;
    final environment = switch (ref.watch(appConfigProvider).env) {
      AppEnv.dev => l10n.environmentDev,
      AppEnv.staging => l10n.environmentStaging,
      AppEnv.prod => null,
    };
    final row = ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 48),
      child: Row(
        children: [
          _Picture(
            url: markaz.logoUrl,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            fallback: ExcludeSemantics(
              child: ColoredBox(
                color: AppColors.emerald,
                child: Center(
                  child: Text(
                    markazInitials(markaz.name),
                    key: const Key('markaz-badge'),
                    style: const TextStyle(
                      color: AppColors.goldLight,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Flexible(
            child: Text(
              bidiText(markaz.name),
              key: const Key('markaz-name'),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: AppColors.text,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          if (environment != null) ...[
            const SizedBox(width: 6),
            Container(
              key: const Key('environment-pill'),
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.goldLight,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                environment,
                style: const TextStyle(
                  color: AppColors.deepGreen,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ],
      ),
    );
    if (!canSwitch) return row;
    return Semantics(
      button: true,
      hint: l10n.moreSwitchMarkaz,
      child: InkWell(
        key: const Key('top-markaz'),
        borderRadius: BorderRadius.circular(10),
        onTap: () => switchMarkaz(context, ref, me),
        child: row,
      ),
    );
  }
}

/// "AN" for "Al-Noor Islamic Academy".
String markazInitials(String name) => name
    .split(RegExp(r'[\s\-]+'))
    .where((word) => word.isNotEmpty)
    .take(2)
    .map((word) => word.characters.first.toUpperCase())
    .join();

/// A 40 px picture, or [fallback] without one or while it can't be loaded.
class _Picture extends StatelessWidget {
  const new({required this.url, required this.shape, required this.fallback});

  final String? url;
  final ShapeBorder shape;
  final Widget fallback;

  @override
  Widget build(BuildContext context) => ClipPath(
    clipper: ShapeBorderClipper(shape: shape),
    child: SizedBox.square(
      dimension: 40,
      child: switch (url) {
        final url? when url.isNotEmpty => Image.network(
          url,
          fit: BoxFit.cover,
          excludeFromSemantics: true,
          errorBuilder: (_, _, _) => fallback,
        ),
        _ => fallback,
      },
    ),
  );
}

class _Banners extends ConsumerWidget {
  const new();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final offline = ref.watch(offlineProvider);
    // Messages aren't counted: each one is queued for a moment, online too.
    final queued =
        ref.watch(attendanceSyncProvider).isNotEmpty ||
        ref.watch(assessmentSyncProvider).isNotEmpty ||
        ref.watch(hifzSyncProvider).isNotEmpty;
    return Column(
      children: [
        if (offline)
          StatusBanner(
            key: const Key('offline-banner'),
            icon: Icons.cloud_off_outlined,
            text: l10n.offlineBanner,
          ),
        const RestrictionBanner(),
        // The offline banner says so already.
        if (queued && !offline)
          StatusBanner(
            key: const Key('queued-banner'),
            icon: Icons.cloud_upload_outlined,
            text: l10n.attendanceSavedOffline,
          ),
      ],
    );
  }
}
