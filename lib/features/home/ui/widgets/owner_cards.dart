import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/widgets/motion.dart';
import 'package:al_riwaq/core/widgets/stat_tile.dart';
import 'package:al_riwaq/core/widgets/status_chip.dart';
import 'package:al_riwaq/l10n/bidi.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// Students, tutors, courses and classes, then unanswered invitations.
class OwnerNumbers extends StatelessWidget {
  const new({
    required this.dashboard,
    required this.onStudents,
    required this.onCourses,
    required this.onTutors,
    required this.onInvitations,
    super.key,
  });

  final MarkazDashboard dashboard;
  final VoidCallback onStudents;
  final VoidCallback onCourses;
  final VoidCallback onTutors;
  final VoidCallback onInvitations;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final d = dashboard;
    return Column(
      children: [
        StatRow(
          children: [
            StatTile(
              key: const Key('owner-students'),
              icon: Icons.people_outline,
              value: d.students,
              label: l10n.homeStatStudents,
              onTap: onStudents,
            ),
            StatTile(
              key: const Key('owner-tutors'),
              icon: Icons.school_outlined,
              value: d.tutors,
              label: l10n.ownerTutors,
              onTap: onTutors,
            ),
          ],
        ),
        const SizedBox(height: 10),
        StatRow(
          children: [
            StatTile(
              key: const Key('owner-courses'),
              icon: Icons.menu_book_outlined,
              value: d.courses,
              label: l10n.ownerCourses,
              onTap: onCourses,
            ),
            StatTile(
              icon: Icons.groups_outlined,
              value: d.classes,
              label: l10n.ownerClasses,
            ),
          ],
        ),
        if (d.pendingInvitations > 0) ...[
          const SizedBox(height: 10),
          Pressable(
            child: Card(
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                key: const Key('owner-invitations'),
                onTap: onInvitations,
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    children: [
                      const IconBadge(
                        icon: Icons.mail_outline,
                        highlighted: true,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          l10n.ownerInvitations(d.pendingInvitations),
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      const Icon(
                        Icons.chevron_right,
                        color: AppColors.textSecondary,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

/// Attendance over the last 30 days; [percent] is null without any.
class OwnerAttendance extends StatelessWidget {
  const new({required this.dashboard, required this.percent, super.key});

  final MarkazDashboard dashboard;
  final int? percent;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (percent case final percent?) ...[
              Text(
                l10n.ownerPercent(percent),
                style: const TextStyle(
                  fontSize: 28,
                  height: 1.2,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.6,
                ),
              ),
              const SizedBox(height: 10),
              _Bar(value: percent / 100),
              const SizedBox(height: 10),
            ],
            Text(
              percent == null
                  ? l10n.studentNoAttendance
                  : l10n.ownerAttendance(
                      dashboard.attendedLast30Days,
                      dashboard.markedLast30Days,
                    ),
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The plan, its status and how much of each limit is used.
class OwnerPlan extends StatelessWidget {
  const new({required this.usage, required this.trialDaysLeft, super.key});

  final SubscriptionUsage usage;
  final int? trialDaysLeft;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final SubscriptionUsage(:plan, :used) = usage;
    final (status, style) = switch (usage.status) {
      SubscriptionStatus.trialing => switch (trialDaysLeft) {
        final days? when days < 0 => (
          l10n.ownerTrialEnded,
          StatusChipStyle.danger,
        ),
        final days? => (l10n.ownerTrialDays(days), StatusChipStyle.gold),
        null => (l10n.ownerPlanActive, StatusChipStyle.success),
      },
      SubscriptionStatus.active => (
        l10n.ownerPlanActive,
        StatusChipStyle.success,
      ),
      SubscriptionStatus.pastDue => (
        l10n.ownerPlanPastDue,
        StatusChipStyle.danger,
      ),
      SubscriptionStatus.cancelled => (
        l10n.ownerPlanCancelled,
        StatusChipStyle.danger,
      ),
    };
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 10,
              runSpacing: 6,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  bidiText(plan.name),
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                StatusChip(label: status, style: style),
              ],
            ),
            for (final (label, count, max) in [
              (l10n.homeStatStudents, used.maxStudents, plan.maxStudents),
              (l10n.ownerCourses, used.maxCourses, plan.maxCourses),
              (l10n.ownerTutors, used.maxTutors, plan.maxTutors),
            ]) ...[
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: Text(label, style: const TextStyle(fontSize: 14)),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    max == null ? '$count' : l10n.ownerUsage(count, max),
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
              if (max != null && max > 0) ...[
                const SizedBox(height: 6),
                _Bar(value: count / max, full: count >= max),
              ],
            ],
          ],
        ),
      ),
    );
  }
}

class _Bar extends StatelessWidget {
  const new({required this.value, this.full = false});

  final double value;

  /// Gold: the limit is reached.
  final bool full;

  @override
  Widget build(BuildContext context) => AnimatedBar(
    value: value,
    color: full ? AppColors.gold : AppColors.emerald,
  );
}
