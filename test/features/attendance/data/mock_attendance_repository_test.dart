import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/attendance/data/mock_attendance_repository.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/mock_data.dart';

void main() {
  late MockDb db;
  late MockAttendanceRepository repo;

  const doneSession = 'session_class_tajweed_a_20261214';
  const futureSession = 'session_class_tajweed_a_20261216';

  setUp(() {
    db = seededDb();
    repo = MockAttendanceRepository(db, latency: Duration.zero);
  });

  AttendanceBulkUpsert upsert(Map<String, AttendanceStatus> marks) =>
      AttendanceBulkUpsert(
        items: [
          for (final MapEntry(key: id, value: status) in marks.entries)
            AttendanceUpsertItem(studentId: id, status: status),
        ],
      );

  test('a DONE session has every enrolled student marked', () async {
    final roster = ok(await repo.getAttendance(doneSession));

    expect(roster.items, hasLength(6));
    expect(roster.items.every((e) => e.attendance != null), isTrue);
    expect(roster.nextCursor, isNull);
  });

  test('a future session lists students unmarked, by first name', () async {
    final roster = ok(await repo.getAttendance(futureSession));

    expect(roster.items.every((e) => e.attendance == null), isTrue);
    final names = roster.items.map((e) => e.student.firstName!).toList();
    expect(names, [...names]..sort());
  });

  test('put upserts rows and returns the full roster', () async {
    final roster = ok(
      await repo.putAttendance(
        futureSession,
        upsert({
          'user_yusuf': AttendanceStatus.present,
          'user_maryam': AttendanceStatus.late,
        }),
      ),
    );

    AttendanceStatus? statusOf(String id) =>
        roster.items.firstWhere((e) => e.studentId == id).attendance?.status;
    expect(roster.items, hasLength(6));
    expect(statusOf('user_yusuf'), AttendanceStatus.present);
    expect(statusOf('user_maryam'), AttendanceStatus.late);
    expect(statusOf('user_hafsa'), isNull);

    final again = ok(
      await repo.putAttendance(
        futureSession,
        upsert({'user_yusuf': AttendanceStatus.absent}),
      ),
    );
    final yusuf = again.items.firstWhere((e) => e.studentId == 'user_yusuf');
    expect(yusuf.attendance?.status, AttendanceStatus.absent);
    expect(yusuf.attendance?.markedById, MockDb.tutorId);
  });

  test('a student not in the class fails the whole request', () async {
    final result = await repo.putAttendance(
      futureSession,
      upsert({
        'user_yusuf': AttendanceStatus.present,
        'user_bilal': AttendanceStatus.present, // Hifz only, not Tajweed
      }),
    );

    expect(err(result), isServerFailure('VALIDATION_FAILED'));
    final roster = ok(await repo.getAttendance(futureSession));
    expect(roster.items.every((e) => e.attendance == null), isTrue);
  });

  test('an empty request is VALIDATION_FAILED', () async {
    expect(
      err(await repo.putAttendance(futureSession, upsert({}))),
      isServerFailure('VALIDATION_FAILED'),
    );
  });

  test('a cancelled session is CONFLICT', () async {
    db.sessions[futureSession] = db.sessions[futureSession]!.copyWith(
      status: ClassStatus.cancelled,
    );

    final result = await repo.putAttendance(
      futureSession,
      upsert({'user_yusuf': AttendanceStatus.present}),
    );

    expect(err(result), isServerFailure('CONFLICT'));
  });

  test('unknown session is NotFound', () async {
    expect(err(await repo.getAttendance('nope')), isA<NotFoundFailure>());
  });

  group('who may mark', () {
    test("the class tutor sees a covered session but can't mark it", () async {
      db.sessions[futureSession] = db.sessions[futureSession]!.copyWith(
        tutorId: MockDb.otherTutorId,
      );

      expect(ok(await repo.getAttendance(futureSession)).items, hasLength(6));
      expect(
        err(
          await repo.putAttendance(
            futureSession,
            upsert({'user_yusuf': AttendanceStatus.present}),
          ),
        ),
        isA<ForbiddenFailure>(),
      );
    });

    test(
      "another tutor's class doesn't exist, unless you are an owner",
      () async {
        const omars = 'session_class_hifz_c_20261215';
        expect(err(await repo.getAttendance(omars)), isA<NotFoundFailure>());

        db.membership = db.membership.copyWith(role: MemberRole.owner);
        final enrolled = ok(await repo.getAttendance(omars)).items.first;
        ok(
          await repo.putAttendance(
            omars,
            upsert({enrolled.studentId: AttendanceStatus.late}),
          ),
        );
      },
    );
  });

  group('edit window', () {
    test('open up to 7 days after the session', () async {
      // Wed 9 Dec 17:15, 6 days 20 h before seedNow.
      ok(
        await repo.putAttendance(
          'session_class_tajweed_a_20261209',
          upsert({'user_yusuf': AttendanceStatus.absent}),
        ),
      );
    });

    test('closed after that: CONFLICT', () async {
      // Mon 7 Dec 17:15, 8 days 20 h before seedNow.
      final result = await repo.putAttendance(
        'session_class_tajweed_a_20261207',
        upsert({'user_yusuf': AttendanceStatus.absent}),
      );
      expect(err(result), isServerFailure('CONFLICT'));
    });
  });

  test('an omitted note is kept, an empty one clears it', () async {
    Future<String?> noteAfter(String? note) async {
      final roster = ok(
        await repo.putAttendance(
          futureSession,
          AttendanceBulkUpsert(
            items: [
              AttendanceUpsertItem(
                studentId: 'user_yusuf',
                status: AttendanceStatus.late,
                note: note,
              ),
            ],
          ),
        ),
      );
      return roster.items
          .firstWhere((e) => e.studentId == 'user_yusuf')
          .attendance
          ?.note;
    }

    expect(await noteAfter('Bus was late'), 'Bus was late');
    expect(await noteAfter(null), 'Bus was late');
    expect(await noteAfter(''), isNull);
  });
}
