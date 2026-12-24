import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/time/clock.dart';
import 'package:al_riwaq/core/time/markaz_time.dart';
import 'package:al_riwaq/features/hifz/data/hifz_repository.dart';
import 'package:al_riwaq/features/hifz/providers/hifz_updates.dart';
import 'package:al_riwaq/features/me/data/me_repository.dart';
import 'package:al_riwaq/features/sessions/data/sessions_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';

/// A student of the class with what was logged today.
typedef SessionHifzRow = ({UserSummary student, List<HifzRecord> records});

class SessionHifzState {
  const new({
    required this.classGroup,
    required this.today,
    required this.rows,
  });

  final ClassGroupDetail classGroup;

  /// Today's Markaz date.
  final DateTime today;

  /// By first name.
  final List<SessionHifzRow> rows;
}

/// The quick list: a class's students and today's entries.
class SessionHifzNotifier extends AsyncNotifier<SessionHifzState> {
  new(this.sessionId);

  final String sessionId;

  static const _defaultTimezone = 'Africa/Nairobi';

  @override
  Future<SessionHifzState> build() async {
    initTimeZones();
    // Watch every dependency before the first await.
    final now = ref.watch(clockProvider)().toUtc();
    final hifzRepo = ref.watch(hifzRepositoryProvider);
    final meFuture = ref.watch(meRepositoryProvider).getMe();
    final sessionFuture = ref
        .watch(sessionsRepositoryProvider)
        .getSession(sessionId);
    // An entry saved on the form: recompute, no refetch.
    SessionHifzState Function()? compose;
    ref.listen(hifzUpdatesProvider, (_, _) {
      final c = compose;
      if (c != null && state.hasValue) state = AsyncData(c());
    });

    final me = (await meFuture).getOrThrow();
    final group = (await sessionFuture).getOrThrow().classGroup;
    final today = markazDate(
      now,
      me.activeMarkaz?.timezone ?? _defaultTimezone,
    );
    final date = isoDate(today);
    // 404 unless the viewer is the class's tutor or an owner.
    final fetched = (await hifzRepo.listForClass(
      group.id,
      date: date,
    )).getOrThrow().items;
    final students = [for (final e in group.enrollments) e.student]
      ..sort((a, b) => (a.firstName ?? '').compareTo(b.firstName ?? ''));

    compose = () {
      final records = applyHifzUpdates(
        fetched,
        ref.read(hifzUpdatesProvider),
        where: (r) => r.date == date,
      );
      return SessionHifzState(
        classGroup: group,
        today: today,
        rows: [
          for (final s in students)
            (
              student: s,
              records: records.where((r) => r.studentId == s.id).toList(),
            ),
        ],
      );
    };
    return compose();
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

final AsyncNotifierProviderFamily<SessionHifzNotifier, SessionHifzState, String>
sessionHifzProvider = AsyncNotifierProvider.autoDispose
    .family<SessionHifzNotifier, SessionHifzState, String>(
      SessionHifzNotifier.new,
    );
