import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/router/app_router.dart';
import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/time/time_format.dart';
import 'package:al_riwaq/core/widgets/confirm_discard.dart';
import 'package:al_riwaq/core/widgets/detail_app_bar.dart';
import 'package:al_riwaq/core/widgets/error_retry_view.dart';
import 'package:al_riwaq/core/widgets/option_grid.dart';
import 'package:al_riwaq/core/widgets/passage_field.dart';
import 'package:al_riwaq/core/widgets/picker_field.dart';
import 'package:al_riwaq/core/widgets/skeleton.dart';
import 'package:al_riwaq/features/assessments/ui/assessment_labels.dart';
import 'package:al_riwaq/features/hifz/domain/hifz_draft.dart';
import 'package:al_riwaq/features/hifz/providers/hifz_form_notifier.dart';
import 'package:al_riwaq/features/hifz/providers/hifz_writer.dart';
import 'package:al_riwaq/features/hifz/ui/hifz_labels.dart';
import 'package:al_riwaq/features/students/domain/student_list_item.dart';
import 'package:al_riwaq/l10n/bidi.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Logs memorisation or revision for a student, or edits [recordId]. Opened
/// from a class ([sessionId]), the entry is for the class's day.
class HifzFormScreen extends ConsumerWidget {
  const new({
    required this.studentId,
    this.recordId,
    this.sessionId,
    super.key,
  });

  final String studentId;
  final String? recordId;
  final String? sessionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final provider = hifzFormProvider((
      studentId: studentId,
      recordId: recordId,
      sessionId: sessionId,
    ));
    final form = ref.watch(provider);
    final data = form.hasError ? null : form.value;

    Future<void> save({bool addAnother = false}) =>
        _save(context, ref.read(provider.notifier), addAnother: addAnother);

    return PopScope(
      canPop: !(data?.dirty ?? false),
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        final discard = await confirmDiscard(
          context,
          body: l10n.hifzDiscardBody,
        );
        if (discard && context.mounted) _leave(context);
      },
      child: Scaffold(
        appBar: DetailAppBar(
          title: recordId == null ? l10n.hifzAdd : l10n.hifzEditTitle,
        ),
        body: form.when(
          data: (state) =>
              _Form(state: state, notifier: ref.read(provider.notifier)),
          loading: () => const Padding(
            padding: EdgeInsets.fromLTRB(16, 18, 16, 24),
            child: SkeletonBox(height: 300, radius: 14),
          ),
          error: (error, _) => ErrorRetryView(
            error: error,
            onRetry: () => ref.invalidate(provider),
          ),
        ),
        bottomNavigationBar: data == null
            ? null
            : _SaveBar(
                saving: data.saving,
                onSave: data.canSave ? save : null,
                showAnother: recordId == null,
                onSaveAnother: data.canSave
                    ? () => save(addAnother: true)
                    : null,
              ),
      ),
    );
  }

  static void _leave(BuildContext context) =>
      context.canPop() ? context.pop() : context.go(AppRoutes.home);

  static Future<void> _save(
    BuildContext context,
    HifzFormNotifier notifier, {
    required bool addAnother,
  }) async {
    final l10n = context.l10n;
    final result = await notifier.save(addAnother: addAnother);
    if (result == null || !context.mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: switch (result) {
            HifzWritten() => Row(
              children: [
                Flexible(child: Text(l10n.attendanceSaved)),
                const SizedBox(width: 8),
                const Icon(Icons.check, size: 20, color: AppColors.surface),
              ],
            ),
            HifzQueued() => Text(l10n.attendanceSavedOffline),
            HifzWriteFailed(:final failure) => Text(
              l10n.join([
                l10n.hifzSaveFailed,
                failureMessage(l10n, failure),
              ], separator: ' '),
            ),
          },
        ),
      );
    if (result is! HifzWriteFailed && !addAnother) _leave(context);
  }
}

class _Form extends StatelessWidget {
  const new({required this.state, required this.notifier});

  final HifzFormState state;
  final HifzFormNotifier notifier;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final draft = state.draft;
    final enabled = !state.saving;
    final student = state.student;

    void edit(HifzDraft Function(HifzDraft d) change) => notifier.edit(change);

    return SingleChildScrollView(
      key: const Key('hifz-form'),
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            bidiText(personName(student.firstName, student.lastName)),
            style: const TextStyle(
              color: AppColors.text,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 16),
          OptionGrid<HifzType>(
            columns: 3,
            selected: draft.type,
            onSelect: enabled
                ? (type) => edit((d) => d.copyWith(type: type))
                : null,
            options: [
              for (final type in HifzType.values)
                (
                  value: type,
                  label: hifzTypeLabel(l10n, type),
                  key: Key('hifz-type-${type.name}'),
                  semantics: null,
                ),
            ],
          ),
          const SizedBox(height: 20),
          _Label(l10n.assessmentPassage),
          PassageField(
            // New fields for the next entry.
            key: ValueKey(state.round),
            keyPrefix: 'hifz',
            required: true,
            surah: draft.surah,
            ayahFrom: draft.ayahFrom,
            ayahTo: draft.ayahTo,
            enabled: enabled,
            onSurah: (v) => edit((d) => d.copyWith(surah: v)),
            onAyahFrom: (v) => edit((d) => d.copyWith(ayahFrom: v)),
            onAyahTo: (v) => edit((d) => d.copyWith(ayahTo: v)),
          ),
          const SizedBox(height: 20),
          _MistakesStepper(
            value: draft.mistakes,
            onChanged: enabled
                ? (v) => edit((d) => d.copyWith(mistakes: v))
                : null,
          ),
          const SizedBox(height: 20),
          _Label(l10n.hifzQuality),
          OptionGrid<Grade>(
            columns: 3,
            selected: draft.quality,
            // The same one again clears it.
            onSelect: enabled
                ? (q) => edit(
                    (d) => d.copyWith(quality: d.quality == q ? null : q),
                  )
                : null,
            options: [
              for (final grade in Grade.values)
                (
                  value: grade,
                  label: gradeLabel(l10n, grade),
                  key: Key('hifz-quality-${grade.name}'),
                  semantics: null,
                ),
            ],
          ),
          const SizedBox(height: 20),
          _Label(l10n.hifzDate),
          PickerField(
            key: const Key('hifz-date'),
            value: _dateLabel(context, draft.date),
            placeholder: '',
            onTap: enabled && !state.dateFixed
                ? () => _pickDate(context)
                : null,
          ),
          const SizedBox(height: 20),
          _Label(l10n.hifzNote),
          TextFormField(
            key: ValueKey('hifz-note-${state.round}'),
            initialValue: draft.notes,
            enabled: enabled,
            minLines: 2,
            maxLines: null,
            maxLength: 2000,
            onChanged: (text) => edit((d) => d.copyWith(notes: text)),
          ),
        ],
      ),
    );
  }

  String _dateLabel(BuildContext context, DateTime date) {
    final l10n = context.l10n;
    final text = MarkazDateFormat(
      Localizations.localeOf(context).toLanguageTag(),
    ).day(date);
    return date == state.today ? l10n.join([l10n.hifzToday, text]) : text;
  }

  Future<void> _pickDate(BuildContext context) async {
    final date = await showModalBottomSheet<DateTime>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: AppColors.surface,
      builder: (context) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: [
            for (final (i, date) in state.dates.indexed)
              ListTile(
                key: Key('hifz-date-$i'),
                title: Text(_dateLabel(context, date)),
                trailing: date == state.draft.date
                    ? const Icon(Icons.check, color: AppColors.emerald)
                    : null,
                onTap: () => Navigator.of(context).pop(date),
              ),
          ],
        ),
      ),
    );
    if (date != null) notifier.edit((d) => d.copyWith(date: date));
  }
}

class _MistakesStepper extends StatelessWidget {
  const new({required this.value, required this.onChanged});

  static const _max = 999;

  final int value;

  /// Null: disabled.
  final ValueChanged<int>? onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final change = onChanged;
    return Row(
      children: [
        Expanded(child: _Label(l10n.hifzMistakes, padded: false)),
        IconButton.outlined(
          key: const Key('hifz-mistakes-less'),
          tooltip: l10n.hifzMistakesLess,
          onPressed: change == null || value == 0
              ? null
              : () => change(value - 1),
          icon: const Icon(Icons.remove),
        ),
        ConstrainedBox(
          constraints: const BoxConstraints(minWidth: 48),
          child: Text(
            '$value',
            key: const Key('hifz-mistakes'),
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.text,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        IconButton.outlined(
          key: const Key('hifz-mistakes-more'),
          tooltip: l10n.hifzMistakesMore,
          onPressed: change == null || value >= _max
              ? null
              : () => change(value + 1),
          icon: const Icon(Icons.add),
        ),
      ],
    );
  }
}

class _Label extends StatelessWidget {
  const new(this.text, {this.padded = true});

  final String text;
  final bool padded;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(bottom: padded ? 8 : 0),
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

class _SaveBar extends StatelessWidget {
  const new({
    required this.saving,
    required this.onSave,
    required this.showAnother,
    required this.onSaveAnother,
  });

  final bool saving;

  /// Null: the passage is missing or wrong, or nothing changed.
  final VoidCallback? onSave;

  /// Hidden when editing.
  final bool showAnother;
  final VoidCallback? onSaveAnother;

  static final _style = ButtonStyle(
    padding: WidgetStateProperty.all(
      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 18, 16, 12),
          child: Row(
            children: [
              if (showAnother) ...[
                Expanded(
                  child: OutlinedButton(
                    key: const Key('hifz-save-another'),
                    style: _style,
                    onPressed: onSaveAnother,
                    child: Text(
                      l10n.hifzSaveAnother,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
              ],
              Expanded(
                child: FilledButton(
                  key: const Key('hifz-save'),
                  style: _style,
                  onPressed: onSave,
                  child: saving
                      ? const SizedBox.square(
                          dimension: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(l10n.hifzSave),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
