import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/router/app_router.dart';
import 'package:al_riwaq/core/time/time_format.dart';
import 'package:al_riwaq/core/widgets/empty_state.dart';
import 'package:al_riwaq/core/widgets/error_retry_view.dart';
import 'package:al_riwaq/core/widgets/page_frame.dart';
import 'package:al_riwaq/features/chats/providers/conversations_notifier.dart';
import 'package:al_riwaq/features/home/providers/home_notifier.dart';
import 'package:al_riwaq/features/home/providers/owner_home_notifier.dart';
import 'package:al_riwaq/features/home/ui/owner_home.dart';
import 'package:al_riwaq/features/home/ui/widgets/home_header.dart';
import 'package:al_riwaq/features/home/ui/widgets/home_skeleton.dart';
import 'package:al_riwaq/features/home/ui/widgets/home_stats.dart';
import 'package:al_riwaq/features/home/ui/widgets/next_class_card.dart';
import 'package:al_riwaq/features/home/ui/widgets/quick_actions.dart';
import 'package:al_riwaq/features/home/ui/widgets/today_schedule.dart';
import 'package:al_riwaq/features/me/providers/me_provider.dart';
import 'package:al_riwaq/features/notifications/providers/unread_notifications.dart';
import 'package:al_riwaq/features/sessions/domain/session_timeline.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// The first tab: the owner's dashboard or the tutor's.
class HomeScreen extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(meProvider);
    if (me.isLoading && !me.hasValue) return const HomeSkeleton();
    if (!me.hasValue) {
      return _Failed(
        error: me.error!,
        onRetry: () => ref.invalidate(meProvider),
      );
    }
    return me.requireValue.role == MemberRole.owner
        ? _load(
            ref.watch(ownerHomeProvider),
            onRetry: () => ref.invalidate(ownerHomeProvider),
            builder: (state) => OwnerHome(state: state),
          )
        : _load(
            ref.watch(homeProvider),
            onRetry: () => ref.invalidate(homeProvider),
            builder: (state) => _TutorHome(state: state),
          );
  }

  static Widget _load<T>(
    AsyncValue<T> value, {
    required VoidCallback onRetry,
    required Widget Function(T) builder,
  }) => value.when(
    data: builder,
    loading: () => const HomeSkeleton(),
    error: (error, _) => _Failed(error: error, onRetry: onRetry),
  );
}

class _Failed extends StatelessWidget {
  const new({required this.error, required this.onRetry});

  final Object error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: ErrorRetryView(error: error, onRetry: onRetry),
    ),
  );
}

/// Tutor Home: greeting, next class, stats, today's schedule, shortcuts.
class _TutorHome extends ConsumerWidget {
  const new({required this.state});

  final HomeState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final timeFormat = MarkazTimeFormat(
      timezone: state.timezone,
      locale: Localizations.localeOf(context).toLanguageTag(),
    );
    final next = state.next;
    void openClass(String id) => context.push(AppRoutes.classDetail(id));
    void openAttendance(String id) => context.push(AppRoutes.attendance(id));

    return PageFrame(
      rounded: false,
      header: HomeHeader(
        overline: l10n.homeGreeting,
        firstName: state.tutorFirstName,
        lastName: state.tutorLastName,
        title: state.tutorTitle,
        unread: ref.watch(unreadNotificationsProvider).value ?? 0,
        onNotifications: () => context.push(AppRoutes.notifications),
      ),
      child: RefreshIndicator(
        color: Theme.of(context).colorScheme.primary,
        onRefresh: () => ref.read(homeProvider.notifier).refresh(),
        child: ListView(
          key: const Key('home-content'),
          // Always scrollable so pull-to-refresh works on a short page.
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.zero,
          children: [
            if (next != null)
              NextClassCard(
                session: next.session,
                isLive: next.status == SessionTimeStatus.live,
                minutesUntil: state.minutesUntilNext,
                timeFormat: timeFormat,
                onStart: () => openClass(next.session.id),
                onAttendance: () => openAttendance(next.session.id),
              )
            else
              const PageHero(),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  HomeStats(
                    classesToday: state.classesToday,
                    students: state.studentCount,
                    toAssess: state.toAssessCount,
                  ),
                  const SizedBox(height: 16),
                  if (state.isEmpty)
                    EmptyState(
                      icon: Icons.event_available_outlined,
                      label: l10n.homeNoClassesToday,
                    )
                  else
                    TodaySchedule(
                      sessions: state.today,
                      attendance: state.attendance,
                      timeFormat: timeFormat,
                      onSeeAll: () => context.go(AppRoutes.schedule),
                      onOpen: openClass,
                    ),
                  const SizedBox(height: 16),
                  QuickActions(
                    onAttendance: next == null
                        ? null
                        : () => openAttendance(next.session.id),
                    onAssess: () => context.push(AppRoutes.newAssessment()),
                    onParents: () {
                      ref
                          .read(chatsFilterProvider.notifier)
                          .selectSegment(ConversationSegment.parents);
                      context.go(AppRoutes.chats);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
