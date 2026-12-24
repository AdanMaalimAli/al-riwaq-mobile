import 'dart:async';

import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/paging.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/classes/data/classes_repository.dart';
import 'package:al_riwaq/features/students/data/students_repository.dart';
import 'package:al_riwaq/features/students/domain/student_list_item.dart';
import 'package:al_riwaq/features/students/providers/progress_updates.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// What the Students list is narrowed to.
class StudentsFilter {
  const new({this.query = '', this.courseId});

  final String query;

  /// Null: every course.
  final String? courseId;

  bool get isActive => query.isNotEmpty || courseId != null;
}

/// Search text and course chip. Changing either reloads [studentsProvider].
class StudentsFilterNotifier extends Notifier<StudentsFilter> {
  /// Wait for a pause in typing before asking the API.
  static const debounce = Duration(milliseconds: 300);

  Timer? _timer;

  @override
  StudentsFilter build() {
    ref.onDispose(() => _timer?.cancel());
    return const StudentsFilter();
  }

  void search(String text) {
    _timer?.cancel();
    _timer = Timer(debounce, () => _setQuery(text));
  }

  void clearSearch() {
    _timer?.cancel();
    _setQuery('');
  }

  void selectCourse(String? courseId) {
    if (courseId == state.courseId) return;
    state = StudentsFilter(query: state.query, courseId: courseId);
  }

  void _setQuery(String text) {
    final query = text.trim();
    if (query == state.query) return;
    state = StudentsFilter(query: query, courseId: state.courseId);
  }
}

final studentsFilterProvider =
    NotifierProvider<StudentsFilterNotifier, StudentsFilter>(
      StudentsFilterNotifier.new,
    );

/// Courses of the tutor's own classes, for the filter chips.
final studentCoursesProvider = FutureProvider<List<CourseSummary>>((ref) async {
  final repo = ref.watch(classesRepositoryProvider);
  final groups = (await collectPages<ClassGroup>((cursor) async {
    final page = await repo.listClasses(
      mine: true,
      active: true,
      cursor: cursor,
      limit: 100,
    );
    return switch (page) {
      Ok(:final value) => Ok((value.items, value.nextCursor)),
      Err(:final failure) => Err(failure),
    };
  })).getOrThrow();
  final courses = {for (final g in groups) g.courseId: g.course};
  return courses.values.toList()..sort((a, b) => a.title.compareTo(b.title));
});

/// The pages loaded so far.
class StudentsState {
  const new({
    required this.items,
    required this.total,
    required this.nextCursor,
    this.loadMoreFailed = false,
  });

  final List<StudentListItem> items;

  /// Students matching the filter, loaded or not.
  final int total;

  /// Null once every page is loaded.
  final String? nextCursor;

  /// The next page failed; [items] stay and the list offers a retry.
  final bool loadMoreFailed;
}

class StudentsNotifier extends AsyncNotifier<StudentsState> {
  /// Counts builds, so a page that arrives after the filter changed or the
  /// list was refreshed is dropped.
  int _generation = 0;
  bool _loadingMore = false;

  @override
  Future<StudentsState> build() async {
    _generation++;
    _loadingMore = false;
    final filter = ref.watch(studentsFilterProvider);
    final repo = ref.watch(studentsRepositoryProvider);
    // Progress changed by a Hifz entry: update the rows, no refetch.
    ref.listen(progressUpdatesProvider, (_, updates) {
      final current = state.value;
      if (current == null || state.isLoading) return;
      state = AsyncData(
        StudentsState(
          items: [
            for (final i in current.items)
              StudentListItem.from(
                applyProgressUpdates(i.student, updates),
                courseId: filter.courseId,
              ),
          ],
          total: current.total,
          nextCursor: current.nextCursor,
          loadMoreFailed: current.loadMoreFailed,
        ),
      );
    });
    final page = (await _fetch(repo, filter)).getOrThrow();
    return StudentsState(
      items: _items(page, filter),
      total: page.total,
      nextCursor: page.nextCursor,
    );
  }

  /// Appends the next page, if there is one and it isn't already loading.
  Future<void> loadMore() async {
    final current = state.value;
    if (current == null ||
        current.nextCursor == null ||
        state.isLoading ||
        _loadingMore) {
      return;
    }
    _loadingMore = true;
    final generation = _generation;
    final filter = ref.read(studentsFilterProvider);
    final result = await _fetch(
      ref.read(studentsRepositoryProvider),
      filter,
      cursor: current.nextCursor,
    );
    if (!ref.mounted || generation != _generation) return;
    _loadingMore = false;
    state = AsyncData(switch (result) {
      Ok(value: final page) => StudentsState(
        items: [...current.items, ..._items(page, filter)],
        total: page.total,
        nextCursor: page.nextCursor,
      ),
      Err() => StudentsState(
        items: current.items,
        total: current.total,
        nextCursor: current.nextCursor,
        loadMoreFailed: true,
      ),
    });
  }

  /// Pull-to-refresh, back to the first page. A failure lands in the state.
  Future<void> refresh() async {
    ref
      ..invalidate(studentCoursesProvider)
      ..invalidateSelf();
    try {
      await future;
    } on Object {
      // Shown by the error state.
    }
  }

  static Future<Result<StudentPage>> _fetch(
    StudentsRepository repo,
    StudentsFilter filter, {
    String? cursor,
  }) => repo.listStudents(
    q: filter.query.isEmpty ? null : filter.query,
    courseId: filter.courseId,
    cursor: cursor,
  );

  List<StudentListItem> _items(StudentPage page, StudentsFilter filter) => [
    for (final s in page.items)
      StudentListItem.from(
        applyProgressUpdates(s, ref.read(progressUpdatesProvider)),
        courseId: filter.courseId,
      ),
  ];
}

final studentsProvider = AsyncNotifierProvider<StudentsNotifier, StudentsState>(
  StudentsNotifier.new,
);
