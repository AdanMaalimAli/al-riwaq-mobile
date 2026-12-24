import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/core/time/clock.dart';
import 'package:al_riwaq/core/time/markaz_time.dart';
import 'package:al_riwaq/features/hifz/data/hifz_repository.dart';
import 'package:al_riwaq/features/hifz/domain/hifz_rules.dart';
import 'package:al_riwaq/features/hifz/providers/hifz_updates.dart';
import 'package:al_riwaq/features/me/data/me_repository.dart';
import 'package:al_riwaq/features/students/data/students_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';

/// The student, and one type or (null) all of them.
typedef HifzHistoryArgs = ({String studentId, HifzType? type});

/// One day of the log, latest entry first.
typedef HifzDay = ({DateTime date, List<HifzRecord> records});

class HifzHistoryState {
  const new({
    required this.today,
    required this.canAdd,
    required this.days,
    required this.nextCursor,
    required this.loadMoreFailed,
  });

  /// Today's Markaz date.
  final DateTime today;

  /// The viewer teaches the student Hifz.
  final bool canAdd;

  /// Newest first, as far as loaded.
  final List<HifzDay> days;

  /// Null once every page is loaded.
  final String? nextCursor;
  final bool loadMoreFailed;
}

class HifzHistoryNotifier extends AsyncNotifier<HifzHistoryState> {
  new(this.args);

  final HifzHistoryArgs args;

  static const _defaultTimezone = 'Africa/Nairobi';

  /// Counts builds, so a page that arrives after a refresh is dropped.
  int _generation = 0;
  bool _loadingMore = false;

  late DateTime _today;
  late bool _canAdd;
  var _fetched = const <HifzRecord>[];
  String? _nextCursor;

  @override
  Future<HifzHistoryState> build() async {
    initTimeZones();
    _generation++;
    _loadingMore = false;
    final now = ref.watch(clockProvider)().toUtc();
    final meFuture = ref.watch(meRepositoryProvider).getMe();
    final studentFuture = ref
        .watch(studentsRepositoryProvider)
        .getStudent(args.studentId);
    final pageFuture = ref
        .watch(hifzRepositoryProvider)
        .listForStudent(args.studentId, type: args.type);
    ref.listen(hifzUpdatesProvider, (_, _) {
      final current = state.value;
      if (current != null && !state.isLoading) {
        state = AsyncData(_compose(loadMoreFailed: current.loadMoreFailed));
      }
    });

    final me = (await meFuture).getOrThrow();
    final student = (await studentFuture).getOrThrow();
    final page = (await pageFuture).getOrThrow();
    _today = markazDate(now, me.activeMarkaz?.timezone ?? _defaultTimezone);
    _canAdd = teachesHifz(student.enrollments);
    _fetched = page.items;
    _nextCursor = page.nextCursor;
    return _compose();
  }

  HifzHistoryState _compose({bool loadMoreFailed = false}) {
    final records = applyHifzUpdates(
      _fetched,
      ref.read(hifzUpdatesProvider),
      where: (r) =>
          r.studentId == args.studentId &&
          (args.type == null || r.type == args.type),
    );
    final byDay = <String, List<HifzRecord>>{};
    for (final r in records) {
      (byDay[r.date] ??= []).add(r);
    }
    return HifzHistoryState(
      today: _today,
      canAdd: _canAdd,
      days: [
        for (final MapEntry(:key, :value) in byDay.entries)
          (date: parseIsoDate(key), records: value),
      ],
      nextCursor: _nextCursor,
      loadMoreFailed: loadMoreFailed,
    );
  }

  /// Appends the next page, if there is one and it isn't already loading.
  Future<void> loadMore() async {
    if (!state.hasValue ||
        state.isLoading ||
        _loadingMore ||
        _nextCursor == null) {
      return;
    }
    _loadingMore = true;
    final generation = _generation;
    final result = await ref
        .read(hifzRepositoryProvider)
        .listForStudent(args.studentId, type: args.type, cursor: _nextCursor);
    if (!ref.mounted || generation != _generation) return;
    _loadingMore = false;
    if (result case Ok(value: final page)) {
      _fetched = [..._fetched, ...page.items];
      _nextCursor = page.nextCursor;
    }
    state = AsyncData(_compose(loadMoreFailed: result is Err));
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
    try {
      await future;
    } on Object {
      // Shown by the error state.
    }
  }
}

final AsyncNotifierProviderFamily<
  HifzHistoryNotifier,
  HifzHistoryState,
  HifzHistoryArgs
>
hifzHistoryProvider = AsyncNotifierProvider.autoDispose
    .family<HifzHistoryNotifier, HifzHistoryState, HifzHistoryArgs>(
      HifzHistoryNotifier.new,
    );
