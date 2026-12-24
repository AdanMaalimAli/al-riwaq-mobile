import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/features/students/providers/students_notifier.dart';
import 'package:al_riwaq/l10n/bidi.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Search field and one chip per course (hidden with a single course).
class StudentsFilters extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<StudentsFilters> createState() => _StudentsFiltersState();
}

class _StudentsFiltersState extends ConsumerState<StudentsFilters> {
  late final _search = TextEditingController(
    text: ref.read(studentsFilterProvider).query,
  );

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final filter = ref.watch(studentsFilterProvider);
    final notifier = ref.read(studentsFilterProvider.notifier);
    final courses = ref.watch(studentCoursesProvider).value ?? const [];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ValueListenableBuilder(
          valueListenable: _search,
          builder: (context, value, _) => TextField(
            key: const Key('students-search'),
            controller: _search,
            onChanged: notifier.search,
            textInputAction: TextInputAction.search,
            // The API's limit for `q`.
            inputFormatters: [LengthLimitingTextInputFormatter(100)],
            decoration: InputDecoration(
              hintText: l10n.studentsSearchHint,
              prefixIcon: const Icon(Icons.search),
              suffixIcon: value.text.isEmpty
                  ? null
                  : IconButton(
                      key: const Key('students-search-clear'),
                      tooltip: l10n.studentsSearchClear,
                      icon: const Icon(Icons.close),
                      onPressed: () {
                        _search.clear();
                        notifier.clearSearch();
                      },
                    ),
            ),
          ),
        ),
        if (courses.length > 1) ...[
          const SizedBox(height: 8),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _chip(
                  key: const Key('students-course-all'),
                  label: l10n.studentsFilterAll,
                  selected: filter.courseId == null,
                  onTap: () => notifier.selectCourse(null),
                ),
                for (final c in courses) ...[
                  const SizedBox(width: 8),
                  _chip(
                    key: Key('students-course-${c.id}'),
                    label: bidiText(c.title),
                    selected: filter.courseId == c.id,
                    onTap: () => notifier.selectCourse(c.id),
                  ),
                ],
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _chip({
    required Key key,
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) => ChoiceChip(
    key: key,
    label: Text(label),
    selected: selected,
    onSelected: (_) => onTap(),
    showCheckmark: false,
    materialTapTargetSize: MaterialTapTargetSize.padded,
    backgroundColor: AppColors.surface,
    selectedColor: AppColors.emerald,
    labelStyle: TextStyle(
      color: selected ? AppColors.goldLight : AppColors.text,
      fontSize: 13,
      fontWeight: FontWeight.w600,
    ),
    shape: StadiumBorder(
      side: BorderSide(color: selected ? AppColors.emerald : AppColors.border),
    ),
  );
}
