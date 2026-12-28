import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/failure.dart';
import 'package:al_riwaq/core/platform/open_url.dart';
import 'package:al_riwaq/core/router/app_router.dart';
import 'package:al_riwaq/core/time/time_format.dart';
import 'package:al_riwaq/core/widgets/error_retry_view.dart';
import 'package:al_riwaq/core/widgets/page_frame.dart';
import 'package:al_riwaq/core/widgets/skeleton.dart';
import 'package:al_riwaq/features/sessions/providers/session_detail_notifier.dart';
import 'package:al_riwaq/features/sessions/ui/widgets/lesson_plan_card.dart';
import 'package:al_riwaq/features/sessions/ui/widgets/session_action_bar.dart';
import 'package:al_riwaq/features/sessions/ui/widgets/session_header.dart';
import 'package:al_riwaq/features/sessions/ui/widgets/session_tools.dart';
import 'package:al_riwaq/features/sessions/ui/widgets/students_card.dart';
import 'package:al_riwaq/l10n/bidi.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// One class: what, when, who, the lesson, tools, and Start / End.
class SessionDetailScreen extends ConsumerWidget {
  const new({required this.sessionId, super.key});

  final String sessionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final provider = sessionDetailProvider(sessionId);
    final session = ref.watch(provider);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final data = session.hasError ? null : session.value;
    final timeFormat = data == null
        ? null
        : MarkazTimeFormat(timezone: data.timezone, locale: locale);

    Future<void> run(
      Future<Failure?> Function() action,
      String failedPrefix,
    ) async {
      final failure = await action();
      if (failure != null && context.mounted) {
        _snack(
          context,
          l10n.join([
            failedPrefix,
            failureMessage(l10n, failure),
          ], separator: ' '),
        );
      }
    }

    return Scaffold(
      appBar: AppBar(
        shape: data == null ? null : PageHero.appBarShape,
        title: Text(l10n.classDetailTitle),
      ),
      body: session.when(
        data: (state) => ListView(
          key: const Key('session-content'),
          padding: EdgeInsets.zero,
          children: [
            PageHero(
              child: SessionHeader(
                state: state,
                timeFormat: timeFormat!,
                dateFormat: MarkazDateFormat(locale),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  LessonPlanCard(
                    topic: state.detail.topic,
                    lesson: state.detail.lesson,
                  ),
                  const SizedBox(height: 12),
                  StudentsCard(students: state.students),
                  if (state.showAttendance) ...[
                    const SizedBox(height: 12),
                    SessionTools(
                      onAttendance: () =>
                          context.push(AppRoutes.attendance(sessionId)),
                      // Not for a substitute or a read-only viewer.
                      onNewAssessment: state.canAssess
                          ? () => context.push(
                              AppRoutes.newAssessment(sessionId: sessionId),
                            )
                          : null,
                      onHifz: state.showHifz
                          ? () => context.push(AppRoutes.sessionHifz(sessionId))
                          : null,
                      // After class the bottom bar shows the counts instead.
                      attendanceNote: switch (state.attendance) {
                        final a?
                            when a.taken && state.status != ClassStatus.done =>
                          l10n.sessionAttendanceSummary(a.attended, a.total),
                        _ => null,
                      },
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
        loading: () => const _SessionSkeleton(),
        error: (error, _) => ErrorRetryView(
          error: error,
          onRetry: () => ref.invalidate(provider),
        ),
      ),
      bottomNavigationBar: data == null
          ? null
          : sessionActionBar(
              state: data,
              timeFormat: timeFormat!,
              onStart: () => run(
                ref.read(provider.notifier).start,
                l10n.sessionStartFailed,
              ),
              onEnd: () async {
                if (await _confirmEnd(context) && context.mounted) {
                  await run(
                    ref.read(provider.notifier).end,
                    l10n.sessionEndFailed,
                  );
                }
              },
              onOpenMeeting: (url) async {
                final opened = await ref.read(openUrlProvider)(url);
                if (!opened && context.mounted) {
                  _snack(context, l10n.sessionOpenLinkFailed);
                }
              },
            ),
    );
  }

  static Future<bool> _confirmEnd(BuildContext context) async {
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.sessionEndConfirmTitle),
        content: Text(l10n.sessionEndConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.actionCancel),
          ),
          FilledButton(
            key: const Key('session-end-confirm'),
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.sessionEnd),
          ),
        ],
      ),
    );
    return confirmed ?? false;
  }

  static void _snack(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}

class _SessionSkeleton extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: context.l10n.sessionLoading,
      container: true,
      child: ExcludeSemantics(
        child: ListView(
          key: const Key('session-skeleton'),
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),
          children: const [
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: SkeletonBox(width: 80, height: 24, radius: 12),
            ),
            SizedBox(height: 12),
            SkeletonBox(width: 240, height: 24),
            SizedBox(height: 12),
            SkeletonBox(width: 200, height: 14),
            SizedBox(height: 8),
            SkeletonBox(width: 120, height: 14),
            SizedBox(height: 24),
            SkeletonBox(height: 120, radius: 14),
            SizedBox(height: 12),
            SkeletonBox(height: 70, radius: 14),
            SizedBox(height: 12),
            SkeletonBox(height: 96, radius: 14),
          ],
        ),
      ),
    );
  }
}
