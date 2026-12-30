import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/core/data/uuid.dart';
import 'package:al_riwaq/core/widgets/async_body.dart';
import 'package:al_riwaq/core/widgets/busy_button.dart';
import 'package:al_riwaq/core/widgets/confirm_discard.dart';
import 'package:al_riwaq/core/widgets/detail_app_bar.dart';
import 'package:al_riwaq/core/widgets/error_note.dart';
import 'package:al_riwaq/core/widgets/labeled_field.dart';
import 'package:al_riwaq/core/widgets/option_grid.dart';
import 'package:al_riwaq/features/courses/data/courses_repository.dart';
import 'package:al_riwaq/features/courses/providers/courses.dart';
import 'package:al_riwaq/features/courses/ui/course_labels.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Creates a course, or changes and archives the one with [courseId].
class CourseFormScreen extends ConsumerWidget {
  const new({this.courseId, super.key});

  final String? courseId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final id = courseId;
    return Scaffold(
      appBar: DetailAppBar(
        title: id == null ? l10n.courseNew : l10n.courseEdit,
      ),
      body: id == null
          ? const _CourseForm(course: null)
          : AsyncBody(
              value: ref.watch(courseProvider(id)),
              loadingLabel: l10n.coursesLoading,
              onRetry: () => ref.invalidate(courseProvider(id)),
              builder: (course) => _CourseForm(course: course),
            ),
    );
  }
}

class _CourseForm extends ConsumerStatefulWidget {
  const new({required this.course});

  /// Null: a new one.
  final CourseDetail? course;

  @override
  ConsumerState<_CourseForm> createState() => _CourseFormState();
}

enum _Saving { form, archive }

class _CourseFormState extends ConsumerState<_CourseForm> {
  static const _maxCapacity = 1000;

  /// One per form, so sending it again never makes a second course.
  final String _key = newUuid();
  late final _title = TextEditingController(text: _old?.title);
  late final _level = TextEditingController(text: _old?.level);
  late final _description = TextEditingController(text: _old?.description);
  late final _capacity = TextEditingController(
    text: _old?.capacity?.toString(),
  );
  late CourseCategory? _category = _old?.category;
  _Saving? _saving;
  Failure? _failure;

  CourseDetail? get _old => widget.course;

  @override
  void dispose() {
    _title.dispose();
    _level.dispose();
    _description.dispose();
    _capacity.dispose();
    super.dispose();
  }

  /// What was typed, or null when empty.
  static String? _text(TextEditingController field) {
    final text = field.text.trim();
    return text.isEmpty ? null : text;
  }

  int? get _capacityValue => int.tryParse(_capacity.text);
  bool get _capacityOk => switch (_capacityValue) {
    null => _capacity.text.isEmpty,
    final n => n >= 1 && n <= _maxCapacity,
  };

  bool get _dirty =>
      _text(_title) != _old?.title ||
      _category != _old?.category ||
      _text(_level) != _old?.level ||
      _text(_description) != _old?.description ||
      _capacityValue != _old?.capacity;

  bool get _complete =>
      _text(_title) != null && _category != null && _capacityOk;

  Future<void> _save() async {
    final title = _text(_title)!;
    final level = _text(_level);
    final description = _text(_description);
    final capacity = _capacityValue;
    final courses = ref.read(coursesProvider.notifier);
    final old = _old;
    await _send(
      _Saving.form,
      () => old == null
          ? courses.create(
              CourseCreate(
                title: title,
                category: _category!,
                level: level,
                description: description,
                capacity: capacity,
              ),
              key: _key,
            )
          : courses.change(
              old.id,
              CourseUpdate(
                title: title == old.title ? null : title,
                category: _category == old.category ? null : _category,
                level: level == old.level ? null : level,
                description: description == old.description
                    ? null
                    : description,
                capacity: capacity == old.capacity ? null : capacity,
              ),
              clear: {
                if (level == null && old.level != null) CourseField.level,
                if (description == null && old.description != null)
                  CourseField.description,
                if (capacity == null && old.capacity != null)
                  CourseField.capacity,
              },
            ),
    );
  }

  Future<void> _setActive({required bool active}) async {
    if (!active && !await _confirmArchive()) return;
    if (!mounted) return;
    await _send(
      _Saving.archive,
      () => ref
          .read(coursesProvider.notifier)
          .change(_old!.id, CourseUpdate(active: active)),
    );
  }

  Future<void> _send(_Saving kind, Future<Failure?> Function() send) async {
    FocusScope.of(context).unfocus();
    setState(() {
      _saving = kind;
      _failure = null;
    });
    final failure = await send();
    if (!mounted) return;
    if (failure == null) {
      Navigator.of(context).pop();
      return;
    }
    setState(() {
      _saving = null;
      _failure = failure;
    });
  }

  Future<bool> _confirmArchive() async {
    final l10n = context.l10n;
    final archive = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.courseArchiveTitle),
        content: Text(l10n.courseArchiveBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.actionCancel),
          ),
          FilledButton(
            key: const Key('course-archive-confirm'),
            style: FilledButton.styleFrom(minimumSize: const Size(64, 48)),
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.courseArchive),
          ),
        ],
      ),
    );
    return archive ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final busy = _saving != null;
    void changed(String _) => setState(() {});
    // Kept alive while sending, also when opened without the list.
    ref.listen(coursesProvider, (_, _) {});
    return PopScope(
      canPop: !_dirty,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop || busy) return;
        final navigator = Navigator.of(context);
        if (await confirmDiscard(context, body: l10n.courseDiscard)) {
          navigator.pop();
        }
      },
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 18, 16, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            LabeledField(
              label: l10n.courseTitle,
              child: TextField(
                key: const Key('course-title'),
                controller: _title,
                enabled: !busy,
                maxLength: 100,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(counterText: ''),
                onChanged: changed,
              ),
            ),
            LabeledField(
              label: l10n.courseSubject,
              child: OptionGrid<CourseCategory>(
                columns: 2,
                selected: _category,
                onSelect: busy ? null : (c) => setState(() => _category = c),
                options: [
                  for (final c in CourseCategory.values)
                    (
                      value: c,
                      label: courseCategoryLabel(l10n, c),
                      key: Key('course-category-${c.name}'),
                      semantics: null,
                    ),
                ],
              ),
            ),
            LabeledField(
              label: l10n.courseLevel,
              child: TextField(
                key: const Key('course-level'),
                controller: _level,
                enabled: !busy,
                maxLength: 50,
                decoration: const InputDecoration(counterText: ''),
                onChanged: changed,
              ),
            ),
            LabeledField(
              label: l10n.courseCapacity,
              child: TextField(
                key: const Key('course-capacity'),
                controller: _capacity,
                enabled: !busy,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(4),
                ],
                decoration: InputDecoration(
                  hintText: l10n.courseNoLimit,
                  errorText: _capacityOk
                      ? null
                      : l10n.courseCapacityRange(_maxCapacity),
                  errorMaxLines: 3,
                ),
                onChanged: changed,
              ),
            ),
            LabeledField(
              label: l10n.courseDescription,
              child: TextField(
                key: const Key('course-description'),
                controller: _description,
                enabled: !busy,
                maxLength: 2000,
                minLines: 3,
                maxLines: 8,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(counterText: ''),
                onChanged: changed,
              ),
            ),
            if (_failure case final failure?)
              ErrorNote(courseFailureMessage(l10n, failure)),
            BusyButton(
              key: const Key('course-save'),
              label: _old == null ? l10n.courseCreate : l10n.courseSave,
              busy: _saving == _Saving.form,
              onPressed: _dirty && _complete && !busy ? _save : null,
            ),
            if (_old case final old?) ...[
              const SizedBox(height: 12),
              OutlinedButton.icon(
                key: const Key('course-archive'),
                // Unsaved changes would be lost.
                onPressed: _dirty || busy
                    ? null
                    : () => _setActive(active: !old.active),
                icon: Icon(
                  old.active
                      ? Icons.archive_outlined
                      : Icons.unarchive_outlined,
                ),
                label: Text(
                  old.active ? l10n.courseArchive : l10n.courseRestore,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
