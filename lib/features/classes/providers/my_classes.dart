import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/paging.dart';
import 'package:al_riwaq/core/time/clock.dart';
import 'package:al_riwaq/core/time/markaz_time.dart';
import 'package:al_riwaq/features/classes/data/classes_repository.dart';
import 'package:al_riwaq/features/me/data/me_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';

/// The active class groups the user teaches.
final FutureProvider<List<ClassGroup>> myClassesProvider =
    FutureProvider.autoDispose<List<ClassGroup>>((ref) async {
      final repo = ref.watch(classesRepositoryProvider);
      final groups = await collectPages<ClassGroup>((cursor) async {
        final page = await repo.listClasses(
          mine: true,
          active: true,
          cursor: cursor,
          limit: 100,
        );
        return page.map((p) => (p.items, p.nextCursor));
      });
      return groups.getOrThrow();
    });

/// A weekly time of a class: a date on that weekday, and the times on it.
typedef ClassSlot = ({DateTime day, DateTime start, DateTime end});

class ClassGroupState {
  const new({required this.group, required this.timezone, required this.slots});

  final ClassGroupDetail group;
  final String timezone;

  /// Monday first.
  final List<ClassSlot> slots;
}

final FutureProviderFamily<ClassGroupState, String> classGroupProvider =
    FutureProvider.autoDispose.family<ClassGroupState, String>((ref, id) async {
      initTimeZones();
      final now = ref.watch(clockProvider)().toUtc();
      final meRepo = ref.watch(meRepositoryProvider);
      final repo = ref.watch(classesRepositoryProvider);
      final (me, result) = await (meRepo.getMe(), repo.getClass(id)).wait;
      final group = result.getOrThrow();
      final timezone =
          me.getOrThrow().activeMarkaz?.timezone ?? 'Africa/Nairobi';
      final monday = startOfWeek(markazDate(now, timezone), DateTime.monday);
      final slots = <ClassSlot>[
        for (final r in group.scheduleRules)
          () {
            // Prisma counts from Sunday = 0.
            final day = addDays(monday, (r.weekday + 6) % 7);
            final [hour, minute] = r.startTime
                .split(':')
                .map(int.parse)
                .toList();
            final start = markazToUtc(
              timezone,
              day.year,
              day.month,
              day.day,
              hour,
              minute,
            );
            return (
              day: day,
              start: start,
              end: start.add(Duration(minutes: r.durationMin)),
            );
          }(),
      ]..sort((a, b) => a.start.compareTo(b.start));
      return ClassGroupState(group: group, timezone: timezone, slots: slots);
    });
