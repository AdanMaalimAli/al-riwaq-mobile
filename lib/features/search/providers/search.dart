import 'dart:async';

import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/paging.dart';
import 'package:al_riwaq/core/time/clock.dart';
import 'package:al_riwaq/core/time/markaz_time.dart';
import 'package:al_riwaq/features/classes/data/classes_repository.dart';
import 'package:al_riwaq/features/me/providers/me_provider.dart';
import 'package:al_riwaq/features/sessions/data/sessions_repository.dart';
import 'package:al_riwaq/features/sessions/domain/session_timeline.dart';
import 'package:al_riwaq/features/sessions/providers/session_updates.dart';
import 'package:al_riwaq/features/students/data/students_repository.dart';
import 'package:al_riwaq/features/students/domain/student_list_item.dart';
import 'package:al_riwaq/features/students/providers/progress_updates.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// What is searched for, once typing pauses.
class SearchQuery extends Notifier<String> {
  static const debounce = Duration(milliseconds: 300);

  Timer? _timer;

  @override
  String build() {
    ref.onDispose(() => _timer?.cancel());
    return '';
  }

  void search(String text) {
    _timer?.cancel();
    _timer = Timer(debounce, () => state = text.trim());
  }

  void clear() {
    _timer?.cancel();
    state = '';
  }
}

final NotifierProvider<SearchQuery, String> searchQueryProvider =
    NotifierProvider.autoDispose<SearchQuery, String>(SearchQuery.new);

typedef SearchSource = ({
  DateTime now,
  String timezone,
  List<ClassGroup> classes,
  List<ClassSession> sessions,
});

/// Classes and the sessions around today, matched on the device: the API has
/// no search for them. Loaded once while the screen is open.
final FutureProvider<SearchSource> searchSourceProvider =
    FutureProvider.autoDispose<SearchSource>((ref) async {
      initTimeZones();
      final now = ref.watch(clockProvider)().toUtc();
      final classesRepo = ref.watch(classesRepositoryProvider);
      final sessionsRepo = ref.watch(sessionsRepositoryProvider);
      final me = await ref.watch(meProvider.future);
      final timezone = me.activeMarkaz?.timezone ?? 'Africa/Nairobi';
      final today = markazDate(now, timezone);
      final (classes, sessions) = await (
        collectPages<ClassGroup>((cursor) async {
          final page = await classesRepo.listClasses(
            // An owner finds every class, as in Students.
            mine: me.role != MemberRole.owner,
            active: true,
            cursor: cursor,
            limit: 100,
          );
          return page.map((p) => (p.items, p.nextCursor));
        }),
        fetchAllSessions(
          sessionsRepo,
          from: markazDayStart(timezone, addDays(today, -7)),
          to: markazDayStart(timezone, addDays(today, 15)),
        ),
      ).wait;
      return (
        now: now,
        timezone: timezone,
        classes: classes.getOrThrow(),
        sessions: sessions.getOrThrow(),
      );
    });

class SearchResults {
  const new({
    required this.timezone,
    required this.classes,
    required this.students,
    required this.sessions,
  });

  final String timezone;
  final List<ClassGroup> classes;
  final List<StudentListItem> students;

  /// Coming ones first, then the latest past ones.
  final List<ClassSession> sessions;

  bool get isEmpty => classes.isEmpty && students.isEmpty && sessions.isEmpty;
}

/// Null while nothing is typed.
final FutureProvider<SearchResults?> searchResultsProvider =
    FutureProvider.autoDispose<SearchResults?>((ref) async {
      final query = ref.watch(searchQueryProvider);
      final studentsRepo = ref.watch(studentsRepositoryProvider);
      final updates = ref.watch(sessionUpdatesProvider);
      final sourceF = ref.watch(searchSourceProvider.future);
      if (query.isEmpty) {
        await sourceF;
        return null;
      }
      final progress = ref.watch(progressUpdatesProvider);
      // A Result never throws, so it can wait for the source.
      final pageF = studentsRepo.listStudents(q: query);
      final source = await sourceF;
      final students = (await pageF).getOrThrow().items;
      final matching = applySessionUpdates(source.sessions, updates)
          .where(
            (s) => matchesSearch(query, [
              s.classGroup.course.title,
              s.classGroup.name,
              s.topic,
            ]),
          )
          .toList();
      final coming =
          matching.where((s) => s.endsAt.isAfter(source.now)).toList()
            ..sort((a, b) => a.startsAt.compareTo(b.startsAt));
      final past = matching.where((s) => !s.endsAt.isAfter(source.now)).toList()
        ..sort((a, b) => b.startsAt.compareTo(a.startsAt));
      return SearchResults(
        timezone: source.timezone,
        classes: [
          for (final c in source.classes)
            if (matchesSearch(query, [c.course.title, c.name])) c,
        ],
        students: [
          for (final s in students)
            StudentListItem.from(applyProgressUpdates(s, progress)),
        ],
        sessions: [...coming, ...past].take(maxSessions).toList(),
      );
    });

/// A class meets several times a week, so its name alone matches many.
const maxSessions = 10;

/// Whether every word of [query] is somewhere in [fields].
bool matchesSearch(String query, List<String?> fields) {
  final text = fields.nonNulls.join(' ').toLowerCase();
  return query.toLowerCase().split(RegExp(r'\s+')).every(text.contains);
}
