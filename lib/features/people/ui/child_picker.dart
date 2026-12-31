import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/widgets/error_retry_view.dart';
import 'package:al_riwaq/core/widgets/initials_avatar.dart';
import 'package:al_riwaq/core/widgets/picker_field.dart';
import 'package:al_riwaq/core/widgets/search_sheet.dart';
import 'package:al_riwaq/features/people/providers/people.dart';
import 'package:al_riwaq/features/students/domain/student_list_item.dart';
import 'package:al_riwaq/l10n/bidi.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Chooses a student of the Markaz as a parent's child.
class ChildPicker extends ConsumerWidget {
  const new({
    required this.placeholder,
    required this.onPicked,
    this.selected,
    this.exclude = const {},
    this.enabled = true,
    super.key,
  });

  final String placeholder;
  final ValueChanged<Student> onPicked;
  final Student? selected;

  /// Students to leave out, by id.
  final Set<String> exclude;
  final bool enabled;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final choices = ref.watch(childChoicesProvider);
    final error = choices.isLoading ? null : choices.error;
    final students = choices.value;
    return PickerField(
      icon: error == null ? Icons.person_add_alt_outlined : Icons.refresh,
      value: switch (selected) {
        final s? => bidiText(personName(s.firstName, s.lastName)),
        null => null,
      },
      placeholder: error == null ? placeholder : failureMessage(l10n, error),
      onTap: switch ((enabled, error, students)) {
        (false, _, _) => null,
        (_, Object(), _) => () => ref.invalidate(childChoicesProvider),
        (_, _, final students?) => () => _pick(context, students),
        _ => null,
      },
    );
  }

  Future<void> _pick(BuildContext context, List<Student> students) async {
    final l10n = context.l10n;
    final picked = await showSearchSheet<Student, Student>(
      context,
      title: l10n.assessmentChooseStudent,
      hint: l10n.studentsSearchHint,
      noMatches: l10n.studentsNoMatches,
      search: (query) {
        final q = query.trim().toLowerCase();
        return [
          for (final s in students)
            if (!exclude.contains(s.id) &&
                personName(s.firstName, s.lastName).toLowerCase().contains(q))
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
        onTap: () => pick(s),
      ),
    );
    if (picked != null) onPicked(picked);
  }
}
