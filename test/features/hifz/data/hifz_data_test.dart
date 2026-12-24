import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/local/app_database.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/hifz/data/drift_pending_hifz_store.dart';
import 'package:al_riwaq/features/hifz/data/mock_hifz_repository.dart';
import 'package:al_riwaq/features/hifz/data/pending_hifz_store.dart';
import 'package:al_riwaq/features/hifz/domain/hifz_draft.dart';
import 'package:al_riwaq/features/hifz/domain/hifz_rules.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/mock_data.dart';
import '../../sessions/session_fakes.dart';

void main() {
  // Seeded for Wednesday 16 Dec 2026.
  late MockDb db;
  late MockHifzRepository repo;

  setUp(() {
    db = seededDb();
    repo = MockHifzRepository(db, latency: Duration.zero);
  });

  HifzRecordCreate entry({
    String date = '2026-12-16',
    HifzType type = HifzType.newPassage,
    int surah = 74,
    int from = 21,
    int to = 56,
  }) => HifzRecordCreate(
    date: date,
    type: type,
    surah: surah,
    ayahFrom: from,
    ayahTo: to,
  );

  StudentProgress hifzOf(String id) => db.progress.firstWhere(
    (p) => p.studentId == id && p.courseId == 'course_hifz30',
  );

  test('seeded progress matches the seeded log', () {
    final yusuf = hifzOf('user_yusuf');
    expect((yusuf.currentSurah, yusuf.currentAyah), (74, 20));
    expect((yusuf.percent, yusuf.juzCompleted), (64, 1));
  });

  group('progress', () {
    test('NEW moves it on; deleting takes it back', () async {
      final change = ok(await repo.createRecord('user_yusuf', entry()));
      final p = change.progress!;
      expect((p.currentSurah, p.currentAyah), (74, 56));
      expect(p.percent, greaterThan(64));
      expect(hifzOf('user_yusuf'), p);

      final back = ok(await repo.deleteRecord(change.record.id)).progress!;
      expect((back.currentAyah, back.percent), (20, 64));
    });

    test('completing the juz counts it', () async {
      for (final (surah, to) in [(74, 56), (75, 40), (76, 31), (77, 50)]) {
        ok(
          await repo.createRecord(
            'user_yusuf',
            entry(surah: surah, from: 1, to: to),
          ),
        );
      }
      final p = hifzOf('user_yusuf');
      expect((p.currentSurah, p.percent, p.juzCompleted), (77, 100, 2));
    });

    test('revision leaves it alone', () async {
      final change = ok(
        await repo.createRecord(
          'user_yusuf',
          entry(type: HifzType.oldRevision),
        ),
      );
      expect(change.progress, isNull);
      expect(hifzOf('user_yusuf').currentAyah, 20);
    });

    test('nothing logged', () {
      expect(hifzProgress(const []), (
        surah: null,
        ayah: null,
        percent: 0,
        juzCompleted: 0,
      ));
    });
  });

  test('dates: up to 7 days back, not in the future', () async {
    ok(await repo.createRecord('user_yusuf', entry(date: '2026-12-09')));
    for (final date in ['2026-12-08', '2026-12-17']) {
      expect(
        err(await repo.createRecord('user_yusuf', entry(date: date))),
        isServerFailure('VALIDATION_FAILED'),
        reason: date,
      );
    }
    final page = ok(
      await repo.listForStudent('user_yusuf', to: '2026-12-08', limit: 1),
    );
    final old = page.items.single;
    expect(old.canEdit, isFalse);
    expect(err(await repo.deleteRecord(old.id)), isA<ForbiddenFailure>());
  });

  test('Ibrahim has Omar: no logging outside a covered session', () async {
    expect(
      err(await repo.createRecord('user_ibrahim', entry())),
      isA<ForbiddenFailure>(),
    );
    expect(
      err(await repo.listForSession('session_class_hifz_c_20261215')),
      isA<NotFoundFailure>(),
    );
  });

  test('a substitute logs for the covered day only', () async {
    // Thursday 17 Dec: Ahmed covers Omar's Group C (Ibrahim is in it).
    db = MockDb.seed(now: DateTime.utc(2026, 12, 18, 10));
    repo = MockHifzRepository(db, latency: Duration.zero);
    final list = ok(await repo.listForSession(Sessions.thursdayCover));
    expect((list.date, list.canLog), ('2026-12-17', true));

    final entryOnDay = entry(date: '2026-12-17', surah: 78, from: 1, to: 5);
    final r = ok(await repo.createRecord('user_ibrahim', entryOnDay)).record;
    expect(r.canEdit, isTrue);
    ok(await repo.updateRecord(r.id, HifzRecordUpdate(mistakes: 1)));
    expect(
      err(await repo.updateRecord(r.id, HifzRecordUpdate(date: '2026-12-18'))),
      isA<ForbiddenFailure>(),
    );
    expect(
      err(await repo.createRecord('user_ibrahim', entry(date: '2026-12-18'))),
      isA<Failure>(),
    );
    ok(await repo.deleteRecord(r.id));
  });

  test('a cancelled cover gives nothing', () async {
    db = MockDb.seed(now: DateTime.utc(2026, 12, 18, 10));
    repo = MockHifzRepository(db, latency: Duration.zero);
    db.sessions[Sessions.thursdayCover] = db.sessions[Sessions.thursdayCover]!
        .copyWith(status: ClassStatus.cancelled);
    expect(
      ok(await repo.listForSession(Sessions.thursdayCover)).canLog,
      isFalse,
    );
    expect(
      err(await repo.createRecord('user_ibrahim', entry(date: '2026-12-17'))),
      isA<Failure>(),
    );
  });

  test('pages follow each other when rows are deleted in between', () async {
    final all = ok(await repo.listForStudent('user_yusuf', limit: 100)).items
        .map((r) => r.id)
        .toList();
    final first = ok(await repo.listForStudent('user_yusuf', limit: 5));
    ok(await repo.deleteRecord(first.items.last.id));
    final second = ok(
      await repo.listForStudent(
        'user_yusuf',
        cursor: first.nextCursor,
        limit: 5,
      ),
    );
    expect(second.items.map((r) => r.id), all.sublist(5, 10));
  });

  test(
    'the drift queue keeps creates and lets a delete replace an edit',
    () async {
      final database = AppDatabase(NativeDatabase.memory());
      addTearDown(database.close);
      final store = DriftPendingHifzStore(database);
      final at = DateTime.utc(2026, 12, 16);
      final record = ok(await repo.createRecord('user_yusuf', entry())).record;

      await store.put(
        PendingHifz.create('k1', 'user_yusuf', entry(), queuedAt: at),
      );
      await store.put(
        PendingHifz.update(
          record,
          HifzPatch(HifzRecordUpdate(mistakes: 2), clear: {HifzField.quality}),
          queuedAt: at.add(const Duration(minutes: 1)),
        ),
      );
      var [created, changed] = await store.all();
      expect(created.createBody, entry());
      expect(changed.patch.toJson(), {'mistakes': 2, 'quality': null});

      await store.put(
        PendingHifz.delete(
          record,
          queuedAt: at.add(const Duration(minutes: 2)),
        ),
      );
      [created, changed] = await store.all();
      expect(changed.operation, HifzOperation.delete);
      expect(changed.recordId, record.id);
    },
  );
}
