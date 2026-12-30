import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/router/app_router.dart';
import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/time/markaz_time.dart';
import 'package:al_riwaq/core/time/time_format.dart';
import 'package:al_riwaq/core/widgets/confirm_discard.dart';
import 'package:al_riwaq/core/widgets/detail_app_bar.dart';
import 'package:al_riwaq/core/widgets/error_retry_view.dart';
import 'package:al_riwaq/core/widgets/initials_avatar.dart';
import 'package:al_riwaq/core/widgets/option_grid.dart';
import 'package:al_riwaq/core/widgets/passage_field.dart';
import 'package:al_riwaq/core/widgets/picker_field.dart';
import 'package:al_riwaq/core/widgets/search_sheet.dart';
import 'package:al_riwaq/core/widgets/skeleton.dart';
import 'package:al_riwaq/features/assessments/domain/assessment_draft.dart';
import 'package:al_riwaq/features/assessments/providers/assessment_form_notifier.dart';
import 'package:al_riwaq/features/assessments/ui/assessment_labels.dart';
import 'package:al_riwaq/features/classes/domain/class_group_name.dart';
import 'package:al_riwaq/features/students/domain/student_list_item.dart';
import 'package:al_riwaq/l10n/bidi.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Records an assessment, or shows and edits [assessmentId].
class AssessmentFormScreen extends ConsumerWidget {
  const new({this.assessmentId, this.studentId, this.sessionId, super.key});

  final String? assessmentId;

  /// Filled in on a new assessment.
  final String? studentId;

  /// The class a new assessment is for; limits the student picker to it.
  final String? sessionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final provider = assessmentFormProvider((
      assessmentId: assessmentId,
      studentId: studentId,
      sessionId: sessionId,
    ));
    final form = ref.watch(provider);
    final data = form.hasError ? null : form.value;

    return PopScope(
      canPop: !(data?.dirty ?? false),
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        final discard = await confirmDiscard(
          context,
          body: l10n.assessmentDiscardBody,
        );
        if (discard && context.mounted) _leave(context);
      },
      child: Scaffold(
        appBar: DetailAppBar(
          title: assessmentId == null
              ? l10n.newAssessmentTitle
              : data?.canEdit ?? false
              ? l10n.assessmentEditTitle
              : l10n.assessmentTitle,
        ),
        body: form.when(
          data: (state) =>
              _Form(state: state, notifier: ref.read(provider.notifier)),
          loading: () => const _FormSkeleton(),
          error: (error, _) => ErrorRetryView(
            error: error,
            onRetry: () => ref.invalidate(provider),
          ),
        ),
        bottomNavigationBar: data == null || !data.canEdit
            ? null
            : _SaveBar(
                saving: data.saving,
                onSave: data.canSave
                    ? () => _save(context, ref.read(provider.notifier))
                    : null,
              ),
      ),
    );
  }

  static void _leave(BuildContext context) =>
      context.canPop() ? context.pop() : context.go(AppRoutes.home);

  static Future<void> _save(
    BuildContext context,
    AssessmentFormNotifier notifier,
  ) async {
    final l10n = context.l10n;
    final result = await notifier.save();
    if (result == null || !context.mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: switch (result) {
            AssessmentSaved() => Row(
              children: [
                Flexible(child: Text(l10n.attendanceSaved)),
                const SizedBox(width: 8),
                const Icon(Icons.check, size: 20, color: AppColors.surface),
              ],
            ),
            AssessmentQueued() => Text(l10n.attendanceSavedOffline),
            AssessmentSaveFailed(:final failure) => Text(
              l10n.join([
                l10n.assessmentSaveFailed,
                failureMessage(l10n, failure),
              ], separator: ' '),
            ),
          },
        ),
      );
    if (result is! AssessmentSaveFailed) _leave(context);
  }
}

class _Form extends StatelessWidget {
  const new({required this.state, required this.notifier});

  final AssessmentFormState state;
  final AssessmentFormNotifier notifier;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final draft = state.draft;
    final enabled = state.canEdit && !state.saving;
    final name = switch (state.studentName) {
      (final first, final last) => bidiText(personName(first, last)),
      null => null,
    };

    return SingleChildScrollView(
      key: const Key('assessment-form'),
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (!state.canEdit) ...[
            _Notice(text: l10n.assessmentReadOnly),
            const SizedBox(height: 16),
          ],
          if (_context(context) case final line?) ...[
            Text(
              line,
              key: const Key('assessment-context'),
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 16),
          ],
          _Label(l10n.assessmentStudent),
          PickerField(
            key: const Key('assessment-student'),
            value: name,
            placeholder: l10n.assessmentChooseStudent,
            // The student of a saved assessment can't change.
            onTap: enabled && state.isNew ? () => _pickStudent(context) : null,
          ),
          const SizedBox(height: 20),
          _Label(l10n.assessmentType),
          OptionGrid<AssessmentType>(
            columns: 2,
            selected: draft.type,
            onSelect: enabled
                ? (type) => notifier.edit((d) => d.copyWith(type: type))
                : null,
            options: [
              for (final type in AssessmentType.values)
                (
                  value: type,
                  label: assessmentTypeLabel(l10n, type),
                  key: Key('assessment-type-${type.name}'),
                  semantics: null,
                ),
            ],
          ),
          const SizedBox(height: 20),
          _Label(l10n.assessmentPassage),
          PassageField(
            keyPrefix: 'assessment',
            surah: draft.surah,
            ayahFrom: draft.ayahFrom,
            ayahTo: draft.ayahTo,
            enabled: enabled,
            onSurah: notifier.setSurah,
            onAyahFrom: (v) => notifier.edit((d) => d.copyWith(ayahFrom: v)),
            onAyahTo: (v) => notifier.edit((d) => d.copyWith(ayahTo: v)),
          ),
          if (draft.hasCriteria) ...[
            const SizedBox(height: 20),
            _Label(l10n.assessmentCriteria),
            for (final criterion in assessmentCriteria) ...[
              Padding(
                padding: const EdgeInsets.only(top: 4, bottom: 6),
                child: Text(
                  criterionLabel(l10n, criterion),
                  style: const TextStyle(color: AppColors.text, fontSize: 14),
                ),
              ),
              OptionGrid<int>(
                columns: 5,
                selected: draft.scores[criterion],
                onSelect: enabled
                    ? (score) => notifier.rate(criterion, score)
                    : null,
                options: [
                  for (var score = 1; score <= 5; score++)
                    (
                      value: score,
                      label: '$score',
                      key: Key('assessment-$criterion-$score'),
                      semantics: l10n.criterionRating(
                        criterionLabel(l10n, criterion),
                        score,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 6),
            ],
          ],
          const SizedBox(height: 20),
          _Label(l10n.assessmentGrade),
          OptionGrid<Grade>(
            columns: 3,
            selected: draft.grade,
            onSelect: enabled
                ? (grade) => notifier.edit((d) => d.copyWith(grade: grade))
                : null,
            options: [
              for (final grade in Grade.values)
                (
                  value: grade,
                  label: gradeLabel(l10n, grade),
                  key: Key('assessment-grade-${grade.name}'),
                  semantics: null,
                ),
            ],
          ),
          const SizedBox(height: 20),
          _Label(l10n.assessmentNotes),
          TextFormField(
            key: const Key('assessment-notes'),
            initialValue: draft.notes,
            enabled: enabled,
            minLines: 3,
            maxLines: null,
            maxLength: 2000,
            onChanged: (text) => notifier.edit((d) => d.copyWith(notes: text)),
          ),
          const SizedBox(height: 8),
          SwitchListTile(
            key: const Key('assessment-share'),
            contentPadding: EdgeInsets.zero,
            title: Text(
              l10n.assessmentShare,
              style: const TextStyle(color: AppColors.text, fontSize: 15),
            ),
            value: draft.shared,
            onChanged: enabled
                ? (on) => notifier.edit((d) => d.copyWith(shared: on))
                : null,
          ),
        ],
      ),
    );
  }

  /// The class it is for, or when and by whom it was recorded.
  String? _context(BuildContext context) {
    final l10n = context.l10n;
    final dates = MarkazDateFormat(
      Localizations.localeOf(context).toLanguageTag(),
    );
    if (state.session case final session?) {
      return l10n.join([
        session.classGroup.displayName,
        dates.day(markazDate(session.startsAt, state.timezone)),
      ]);
    }
    if (state.assessment case final a?) {
      return l10n.join([
        if (a.title case final title? when title.trim().isNotEmpty)
          bidiText(title),
        dates.shortDate(markazDate(a.createdAt, state.timezone)),
        bidiText(personName(a.tutor.firstName, a.tutor.lastName)),
      ]);
    }
    return null;
  }

  Future<void> _pickStudent(BuildContext context) async {
    final l10n = context.l10n;
    final id = await showSearchSheet<String, Student>(
      context,
      title: l10n.assessmentChooseStudent,
      hint: l10n.studentsSearchHint,
      noMatches: l10n.studentsNoMatches,
      search: (query) {
        final q = query.trim().toLowerCase();
        return [
          for (final s in state.students)
            if (personName(s.firstName, s.lastName).toLowerCase().contains(q))
              s,
        ];
      },
      tile: (s, pick) => ListTile(
        key: Key('pick-${s.id}'),
        contentPadding: EdgeInsets.zero,
        leading: InitialsAvatar(
          firstName: s.firstName,
          lastName: s.lastName,
          size: 40,
        ),
        title: Text(bidiText(personName(s.firstName, s.lastName))),
        onTap: () => pick(s.id),
      ),
    );
    if (id != null) notifier.edit((d) => d.copyWith(studentId: id));
  }
}

class _Label extends StatelessWidget {
  const new(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Text(
      text,
      style: const TextStyle(
        color: AppColors.textSecondary,
        fontSize: 13,
        fontWeight: FontWeight.w600,
      ),
    ),
  );
}

class _Notice extends StatelessWidget {
  const new({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) => Container(
    key: const Key('assessment-read-only'),
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: AppColors.neutralBg,
      borderRadius: BorderRadius.circular(12),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(Icons.lock_outline, color: AppColors.textSecondary),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 13,
            ),
          ),
        ),
      ],
    ),
  );
}

class _SaveBar extends StatelessWidget {
  const new({required this.saving, required this.onSave});

  final bool saving;

  /// Null: something required is missing, wrong, or nothing changed.
  final VoidCallback? onSave;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: const BoxDecoration(
      color: AppColors.surface,
      border: Border(top: BorderSide(color: AppColors.border)),
    ),
    child: SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 18, 16, 12),
        child: FilledButton(
          key: const Key('assessment-save'),
          onPressed: onSave,
          child: saving
              ? const SizedBox.square(
                  dimension: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text(context.l10n.assessmentSave),
        ),
      ),
    ),
  );
}

class _FormSkeleton extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => Semantics(
    label: context.l10n.assessmentLoading,
    container: true,
    child: ListView(
      key: const Key('assessment-skeleton'),
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 24),
      children: const [
        SkeletonBox(height: 52, radius: 12),
        SizedBox(height: 20),
        SkeletonBox(height: 96, radius: 12),
        SizedBox(height: 20),
        SkeletonBox(height: 52, radius: 12),
        SizedBox(height: 20),
        SkeletonBox(height: 44, radius: 12),
      ],
    ),
  );
}
