import 'package:al_riwaq/core/router/app_router.dart';
import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/time/time_format.dart';
import 'package:al_riwaq/core/widgets/detail_app_bar.dart';
import 'package:al_riwaq/core/widgets/empty_state.dart';
import 'package:al_riwaq/core/widgets/error_retry_view.dart';
import 'package:al_riwaq/core/widgets/initials_avatar.dart';
import 'package:al_riwaq/core/widgets/read_only_notice.dart';
import 'package:al_riwaq/core/widgets/skeleton.dart';
import 'package:al_riwaq/features/classes/domain/class_group_name.dart';
import 'package:al_riwaq/features/hifz/domain/hifz_rules.dart';
import 'package:al_riwaq/features/hifz/providers/session_hifz_notifier.dart';
import 'package:al_riwaq/features/hifz/ui/hifz_labels.dart';
import 'package:al_riwaq/features/hifz/ui/widgets/hifz_actions.dart';
import 'package:al_riwaq/features/students/domain/student_list_item.dart';
import 'package:al_riwaq/l10n/bidi.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Quick Hifz logging for a class: each student with the entries of the
/// class's day and +.
class SessionHifzScreen extends ConsumerWidget {
  const new({required this.sessionId, super.key});

  final String sessionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final provider = sessionHifzProvider(sessionId);
    final dates = MarkazDateFormat(
      Localizations.localeOf(context).toLanguageTag(),
    );
    return Scaffold(
      appBar: DetailAppBar(title: l10n.hifzTool),
      body: ref
          .watch(provider)
          .when(
            data: (state) => RefreshIndicator(
              color: Theme.of(context).colorScheme.primary,
              onRefresh: ref.read(provider.notifier).refresh,
              child: ListView(
                key: const Key('session-hifz'),
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(16, 18, 16, 24),
                children: [
                  Text(
                    l10n.join([
                      state.classGroup.displayName,
                      if (state.date == state.today) l10n.hifzToday,
                      dates.day(state.date),
                    ]),
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 12),
                  if (!state.canLog) ...[
                    ReadOnlyNotice(
                      key: const Key('hifz-read-only'),
                      text: state.date.isAfter(state.today)
                          ? l10n.hifzReadOnlyFuture
                          : l10n.hifzReadOnlyWindow(hifzWindowDays),
                    ),
                    const SizedBox(height: 12),
                  ],
                  if (state.rows.isEmpty)
                    EmptyState(
                      icon: Icons.group_outlined,
                      label: l10n.hifzNoStudents,
                    )
                  else
                    Card(
                      clipBehavior: Clip.antiAlias,
                      child: Column(
                        children: [
                          for (final (i, row) in state.rows.indexed) ...[
                            if (i > 0) const Divider(height: 1),
                            _Row(
                              row: row,
                              sessionId: sessionId,
                              canLog: state.canLog,
                            ),
                          ],
                        ],
                      ),
                    ),
                ],
              ),
            ),
            loading: () => Semantics(
              label: l10n.hifzLoading,
              container: true,
              child: const Padding(
                padding: EdgeInsets.fromLTRB(16, 18, 16, 24),
                child: SkeletonBox(height: 300, radius: 14),
              ),
            ),
            error: (error, _) => ErrorRetryView(
              error: error,
              onRetry: () => ref.invalidate(provider),
            ),
          ),
    );
  }
}

class _Row extends StatelessWidget {
  const new({required this.row, required this.sessionId, required this.canLog});

  final SessionHifzRow row;
  final String sessionId;
  final bool canLog;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final s = row.student;
    final name = bidiText(personName(s.firstName, s.lastName));
    return Padding(
      key: Key('hifz-student-${s.id}'),
      padding: const EdgeInsetsDirectional.fromSTEB(12, 8, 4, 8),
      child: Row(
        children: [
          InitialsAvatar(
            firstName: s.firstName,
            lastName: s.lastName,
            size: 40,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    color: AppColors.text,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                for (final r in row.records)
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: HifzActions(
                      record: r,
                      sessionId: sessionId,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.neutralBg,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          hifzSummary(context, r),
                          style: const TextStyle(
                            color: AppColors.text,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          if (canLog)
            IconButton(
              key: Key('hifz-add-${s.id}'),
              tooltip: l10n.hifzAddFor(name),
              color: AppColors.emerald,
              icon: const Icon(Icons.add),
              onPressed: () =>
                  context.push(AppRoutes.newHifz(s.id, sessionId: sessionId)),
            ),
        ],
      ),
    );
  }
}
