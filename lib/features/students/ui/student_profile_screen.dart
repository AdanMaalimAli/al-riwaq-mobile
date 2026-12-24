import 'package:al_riwaq/core/platform/open_url.dart';
import 'package:al_riwaq/core/router/app_router.dart';
import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/widgets/empty_state.dart';
import 'package:al_riwaq/core/widgets/error_retry_view.dart';
import 'package:al_riwaq/core/widgets/skeleton.dart';
import 'package:al_riwaq/features/hifz/ui/widgets/hifz_today_card.dart';
import 'package:al_riwaq/features/students/providers/student_profile_notifier.dart';
import 'package:al_riwaq/features/students/ui/widgets/assessments_card.dart';
import 'package:al_riwaq/features/students/ui/widgets/profile_cards.dart';
import 'package:al_riwaq/features/students/ui/widgets/profile_header.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// One student: classes, parent contact, progress, attendance, assessments.
class StudentProfileScreen extends ConsumerWidget {
  const new({required this.studentId, super.key});

  final String studentId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = studentProfileProvider(studentId);
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.studentProfileTitle)),
      body: ref
          .watch(provider)
          .when(
            data: (state) => RefreshIndicator(
              color: Theme.of(context).colorScheme.primary,
              onRefresh: ref.read(provider.notifier).refresh,
              child: _content(context, ref, state),
            ),
            loading: () => const _ProfileSkeleton(),
            error: (error, _) => ErrorRetryView(
              error: error,
              onRetry: () => ref.invalidate(provider),
            ),
          ),
    );
  }

  Widget _content(
    BuildContext context,
    WidgetRef ref,
    StudentProfileState state,
  ) {
    final l10n = context.l10n;
    final phone = state.parentPhone;
    return ListView(
      key: const Key('student-content'),
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        ProfileHeader(
          state: state,
          // Chats is a tab, so this leaves the profile (as Home's Parents).
          onMessage: state.guardians.isEmpty
              ? null
              : () => context.go(AppRoutes.chats),
          onCall: phone == null ? null : () => _call(context, ref, phone),
        ),
        const SizedBox(height: 20),
        ProgressCard(progress: state.student.progress),
        if (state.hifzToday case final today?) ...[
          const SizedBox(height: 12),
          HifzTodayCard(studentId: studentId, records: today),
        ],
        const SizedBox(height: 12),
        AttendanceCard(
          rate: state.attendanceRate,
          attended: state.student.attendedLast30Days,
          total: state.student.markedLast30Days,
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: Text(
                l10n.studentRecentAssessments,
                style: const TextStyle(
                  color: AppColors.text,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            if (state.latestAssessments.isNotEmpty)
              TextButton(
                key: const Key('student-see-all'),
                onPressed: () =>
                    context.push(AppRoutes.studentAssessments(studentId)),
                style: TextButton.styleFrom(minimumSize: const Size(44, 44)),
                child: Text(l10n.homeSeeAll),
              ),
          ],
        ),
        const SizedBox(height: 4),
        if (state.latestAssessments.isEmpty)
          EmptyState(
            icon: Icons.grading_outlined,
            label: l10n.studentNoAssessments,
          )
        else
          AssessmentsCard(
            assessments: state.latestAssessments,
            timezone: state.timezone,
          ),
        const SizedBox(height: 12),
        ParentCard(guardians: state.guardians),
      ],
    );
  }

  /// Opens the dialer with the number filled in; the tutor places the call.
  static Future<void> _call(
    BuildContext context,
    WidgetRef ref,
    String phone,
  ) async {
    final uri = Uri(
      scheme: 'tel',
      path: phone.replaceAll(RegExp('[^0-9+]'), ''),
    );
    final opened = await ref.read(openUrlProvider)(uri);
    if (!opened && context.mounted) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(context.l10n.studentCallFailed)));
    }
  }
}

class _ProfileSkeleton extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: context.l10n.studentProfileLoading,
      container: true,
      child: ListView(
        key: const Key('student-skeleton'),
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: const [
          Row(
            children: [
              SkeletonBox(height: 64, circle: true),
              SizedBox(width: 16),
              Expanded(child: SkeletonBox(height: 40)),
            ],
          ),
          SizedBox(height: 16),
          SkeletonBox(height: 48, radius: 12),
          SizedBox(height: 20),
          SkeletonBox(height: 160, radius: 14),
          SizedBox(height: 12),
          SkeletonBox(height: 88, radius: 14),
          SizedBox(height: 20),
          SkeletonBox(height: 180, radius: 14),
        ],
      ),
    );
  }
}
