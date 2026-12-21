import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/local/app_database.dart';
import 'package:al_riwaq/features/attendance/data/drift_pending_attendance_store.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late DriftPendingAttendanceStore store;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    store = DriftPendingAttendanceStore(db);
  });

  tearDown(() => db.close());

  AttendanceUpsertItem item(
    String studentId,
    AttendanceStatus status, [
    String? note,
  ]) => AttendanceUpsertItem(studentId: studentId, status: status, note: note);

  test('queues, merges the latest mark per student, and removes', () async {
    expect(await store.all(), isEmpty);

    await store.put('s1', [
      item('yusuf', AttendanceStatus.present),
      item('maryam', AttendanceStatus.absent),
    ]);
    await store.put('s1', [
      item('maryam', AttendanceStatus.late, 'Bus was late'),
      item('hafsa', AttendanceStatus.present),
    ]);

    final s1 = (await store.forSession('s1'))!;
    expect(
      {for (final i in s1.items) i.studentId: (i.status, i.note)},
      {
        'yusuf': (AttendanceStatus.present, null),
        'maryam': (AttendanceStatus.late, 'Bus was late'),
        'hafsa': (AttendanceStatus.present, null),
      },
    );

    await store.put('s2', [item('ali', AttendanceStatus.absent)]);
    expect((await store.all()).map((p) => p.sessionId), ['s1', 's2']);

    await store.remove('s1');
    expect(await store.forSession('s1'), isNull);
    expect((await store.all()).map((p) => p.sessionId), ['s2']);
  });

  test('keeps an empty note (which clears it on the API)', () async {
    await store.put('s1', [item('yusuf', AttendanceStatus.late, '')]);
    expect((await store.forSession('s1'))!.items.single.note, '');
  });
}
