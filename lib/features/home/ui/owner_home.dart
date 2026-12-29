import 'package:al_riwaq/core/router/app_router.dart';
import 'package:al_riwaq/core/time/time_format.dart';
import 'package:al_riwaq/core/widgets/page_frame.dart';
import 'package:al_riwaq/core/widgets/section_title.dart';
import 'package:al_riwaq/features/home/providers/owner_home_notifier.dart';
import 'package:al_riwaq/features/home/ui/widgets/home_header.dart';
import 'package:al_riwaq/features/home/ui/widgets/owner_cards.dart';
import 'package:al_riwaq/features/home/ui/widgets/owner_today.dart';
import 'package:al_riwaq/features/home/ui/widgets/today_schedule.dart';
import 'package:al_riwaq/features/notifications/providers/unread_notifications.dart';
import 'package:al_riwaq/l10n/bidi.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// The owner's home: the whole Markaz at a glance.
class OwnerHome extends ConsumerWidget {
  const new({required this.state, super.key});

  final OwnerHomeState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final dashboard = state.dashboard;
    return PageFrame(
      rounded: false,
      header: HomeHeader(
        overline: bidiText(state.markazName),
        firstName: state.user.firstName,
        lastName: state.user.lastName,
        title: state.user.title,
        unread: ref.watch(unreadNotificationsProvider).value ?? 0,
        onNotifications: () => context.push(AppRoutes.notifications),
      ),
      child: RefreshIndicator(
        color: Theme.of(context).colorScheme.primary,
        onRefresh: () => ref.read(ownerHomeProvider.notifier).refresh(),
        child: ListView(
          key: const Key('owner-home-content'),
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.zero,
          children: [
            OwnerToday(state: state),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SectionTitle(l10n.ownerYourMarkaz),
                  const SizedBox(height: 4),
                  OwnerNumbers(
                    dashboard: dashboard,
                    onStudents: () => context.go(AppRoutes.students),
                    onCourses: () => context.push(AppRoutes.courses),
                  ),
                  if (state.today.isNotEmpty) ...[
                    const SizedBox(height: 16),
                    TodaySchedule(
                      title: l10n.ownerTodayClasses,
                      sessions: state.today,
                      tutorNames: state.tutorNames,
                      attendance: const {},
                      timeFormat: MarkazTimeFormat(
                        timezone: state.timezone,
                        locale: Localizations.localeOf(context).toLanguageTag(),
                      ),
                      onSeeAll: () => context.go(AppRoutes.schedule),
                      onOpen: (id) => context.push(AppRoutes.classDetail(id)),
                    ),
                  ],
                  const SizedBox(height: 16),
                  SectionTitle(l10n.homeAttendance),
                  const SizedBox(height: 4),
                  OwnerAttendance(
                    dashboard: dashboard,
                    percent: state.attendancePercent,
                  ),
                  if (dashboard.subscription case final usage?) ...[
                    const SizedBox(height: 16),
                    SectionTitle(l10n.ownerPlan),
                    const SizedBox(height: 4),
                    OwnerPlan(usage: usage, trialDaysLeft: state.trialDaysLeft),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
