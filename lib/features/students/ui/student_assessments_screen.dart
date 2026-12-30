import 'package:al_riwaq/core/router/app_router.dart';
import 'package:al_riwaq/core/widgets/detail_app_bar.dart';
import 'package:al_riwaq/core/widgets/empty_state.dart';
import 'package:al_riwaq/core/widgets/error_retry_view.dart';
import 'package:al_riwaq/core/widgets/skeleton.dart';
import 'package:al_riwaq/features/students/providers/student_profile_notifier.dart';
import 'package:al_riwaq/features/students/ui/widgets/assessments_card.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Every assessment of one student, newest first ("See all").
class StudentAssessmentsScreen extends ConsumerWidget {
  const new({required this.studentId, super.key});

  final String studentId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final provider = studentAssessmentsProvider(studentId);
    return Scaffold(
      appBar: DetailAppBar(
        title: l10n.studentAssessmentsTitle,
        actions: [
          IconButton(
            key: const Key('student-assessment-add'),
            tooltip: l10n.newAssessmentTitle,
            icon: const Icon(Icons.add),
            onPressed: () =>
                context.push(AppRoutes.newAssessment(studentId: studentId)),
          ),
        ],
      ),
      body: ref
          .watch(provider)
          .when(
            data: (state) => RefreshIndicator(
              color: Theme.of(context).colorScheme.primary,
              onRefresh: ref.read(provider.notifier).refresh,
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(16, 18, 16, 24),
                children: [
                  if (state.assessments.isEmpty)
                    EmptyState(
                      icon: Icons.grading_outlined,
                      label: l10n.studentNoAssessments,
                    )
                  else
                    AssessmentsCard(
                      assessments: state.assessments,
                      timezone: state.timezone,
                    ),
                ],
              ),
            ),
            loading: () => const Padding(
              padding: EdgeInsets.fromLTRB(16, 18, 16, 24),
              child: SkeletonBox(height: 200, radius: 14),
            ),
            error: (error, _) => ErrorRetryView(
              error: error,
              onRetry: () => ref.invalidate(provider),
            ),
          ),
    );
  }
}
