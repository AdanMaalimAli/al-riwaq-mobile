import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/core/router/app_router.dart';
import 'package:al_riwaq/features/hifz/data/pending_hifz_store.dart';
import 'package:al_riwaq/features/hifz/providers/hifz_sync.dart';
import 'package:al_riwaq/features/hifz/ui/hifz_form_screen.dart';
import 'package:al_riwaq/features/hifz/ui/hifz_history_screen.dart';
import 'package:al_riwaq/features/hifz/ui/session_hifz_screen.dart';
import 'package:al_riwaq/features/students/providers/students_notifier.dart';
import 'package:al_riwaq/features/students/ui/student_profile_screen.dart';
import 'package:al_riwaq/main.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/app_overrides.dart';
import '../../../helpers/golden.dart';
import '../../../helpers/pump_app.dart';
import '../../sessions/session_fakes.dart';
import '../hifz_fakes.dart';

// Today is Monday 14 Dec 2026. Yusuf has entries today; the others' latest
// are from yesterday.
void main() {
  late MockDb db;
  late ControlledHifz repo;
  late InMemoryPendingHifzStore store;

  void seedAt(DateTime now) {
    db = MockDb.seed(now: now);
    repo = ControlledHifz(db);
    store = InMemoryPendingHifzStore();
  }

  setUp(() => seedAt(mondayNow));

  Finder key(String k) => find.byKey(Key(k));

  ProviderContainer container(WidgetTester tester) =>
      ProviderScope.containerOf(tester.element(find.byType(AlRiwaqApp)));

  Future<void> push(WidgetTester tester, String location) async {
    container(tester).read(routerProvider).push<void>(location).ignore();
    await tester.pumpAndSettle();
  }

  Future<void> open(
    WidgetTester tester,
    String location, {
    Locale? locale,
    double height = 1700,
  }) async {
    tester.usePhoneSize();
    tester.view.physicalSize = Size(390, height);
    await tester.pumpFullApp(
      mockOverrides(db, hifz: repo, pendingHifz: store),
      locale: locale,
    );
    await push(tester, location);
  }

  Future<void> tap(WidgetTester tester, String k) async {
    await tester.tap(key(k));
    await tester.pumpAndSettle();
  }

  Future<void> type(WidgetTester tester, String k, String text) async {
    await tester.enterText(key(k), text);
    await tester.pumpAndSettle();
  }

  Future<void> passage(WidgetTester tester, int surah, int from, int to) async {
    await tap(tester, 'hifz-surah');
    await type(tester, 'sheet-search', '$surah');
    await tap(tester, 'surah-$surah');
    await type(tester, 'hifz-ayah-from', '$from');
    await type(tester, 'hifz-ayah-to', '$to');
  }

  bool enabled(WidgetTester tester, String k) =>
      tester.widget<ButtonStyleButton>(key(k)).onPressed != null;

  /// The record id of [student]'s latest entry of [type].
  String latest(String student, HifzType type) => db.hifzRecords.values
      .where((r) => r.studentId == student && r.type == type)
      .reduce((a, b) => a.date.compareTo(b.date) >= 0 ? a : b)
      .id;

  final newYusuf = AppRoutes.newHifz('user_yusuf');

  group('form', () {
    testWidgets('needs a surah and a range that fits it', (tester) async {
      await open(tester, newYusuf);
      expect(enabled(tester, 'hifz-save'), isFalse);
      expect(enabled(tester, 'hifz-save-another'), isFalse);

      await tap(tester, 'hifz-surah');
      expect(key('surah-none'), findsNothing);
      await type(tester, 'sheet-search', 'ikhlas');
      await tap(tester, 'surah-112');
      expect(findText('112. Al-Ikhlas · الإخلاص'), findsOneWidget);
      await type(tester, 'hifz-ayah-from', '1');
      // Both ends are needed.
      expect(enabled(tester, 'hifz-save'), isFalse);
      await type(tester, 'hifz-ayah-to', '5');
      expect(findText('Enter 1 to 4'), findsOneWidget);
      expect(enabled(tester, 'hifz-save'), isFalse);
      await type(tester, 'hifz-ayah-to', '4');
      expect(enabled(tester, 'hifz-save'), isTrue);
    });

    testWidgets('saves what was filled in and returns', (tester) async {
      await open(tester, AppRoutes.studentHifz('user_yusuf'));
      await tap(tester, 'hifz-add');
      await tap(tester, 'hifz-type-recentRevision');
      await passage(tester, 67, 1, 30);
      expect(enabled(tester, 'hifz-save'), isTrue);
      await tap(tester, 'hifz-mistakes-more');
      await tap(tester, 'hifz-mistakes-more');
      await tap(tester, 'hifz-mistakes-less');
      await tap(tester, 'hifz-quality-good');
      await tap(tester, 'hifz-date');
      expect(key('hifz-date-7'), findsOneWidget);
      expect(key('hifz-date-8'), findsNothing);
      await tap(tester, 'hifz-date-1');
      await type(tester, 'hifz-note-0', 'x');
      await tap(tester, 'hifz-save');

      final body = repo.creates.single;
      expect(body.type, HifzType.recentRevision);
      expect((body.surah, body.ayahFrom, body.ayahTo), (67, 1, 30));
      expect((body.mistakes, body.quality), (1, Grade.good));
      expect((body.date, body.notes), ('2026-12-13', 'x'));
      expect(find.byType(HifzHistoryScreen), findsOneWidget);
      expect(findText('Saved'), findsOneWidget);
      expect(findText('Sabqi · Al-Mulk 1–30 · Good'), findsWidgets);
    });

    testWidgets('Save & add another keeps student and type, clears the rest', (
      tester,
    ) async {
      await open(tester, newYusuf);
      await tap(tester, 'hifz-type-oldRevision');
      await passage(tester, 78, 1, 16);
      await tap(tester, 'hifz-mistakes-more');
      await tap(tester, 'hifz-quality-good');
      await type(tester, 'hifz-note-0', 'First');
      await tap(tester, 'hifz-save-another');

      expect(find.byType(HifzFormScreen), findsOneWidget);
      expect(findText('Yusuf Ali'), findsOneWidget);
      expect(findText('Choose a surah'), findsOneWidget);
      expect(key('hifz-ayah-from'), findsNothing);
      expect(tester.widget<Text>(key('hifz-mistakes')).data, '0');
      expect(findText('First'), findsNothing);
      expect(enabled(tester, 'hifz-save'), isFalse);

      await passage(tester, 79, 1, 14);
      await tap(tester, 'hifz-save');
      expect(repo.creates.map((c) => (c.type, c.surah, c.quality)), [
        (HifzType.oldRevision, 78, Grade.good),
        (HifzType.oldRevision, 79, null),
      ]);
      expect(find.byType(HifzFormScreen), findsNothing);
    });

    testWidgets('leaving with unsaved changes asks first', (tester) async {
      await open(tester, newYusuf);
      await tap(tester, 'hifz-mistakes-more');
      await tester.pageBack();
      await tester.pumpAndSettle();
      await tap(tester, 'discard-keep-editing');
      expect(find.byType(HifzFormScreen), findsOneWidget);
      await tester.pageBack();
      await tester.pumpAndSettle();
      await tap(tester, 'discard-confirm');
      expect(find.byType(HifzFormScreen), findsNothing);
    });
  });

  group('profile', () {
    testWidgets('sabaq shows on the card and moves the progress', (
      tester,
    ) async {
      await open(tester, AppRoutes.studentProfile('user_bilal'));
      // The Students list is loaded too.
      container(tester).listen(studentsProvider, (_, _) {});
      await tester.pumpAndSettle();
      expect(findText('Nothing recorded today'), findsOneWidget);
      expect(findText('At-Tariq, ayah 5'), findsOneWidget);

      await tap(tester, 'hifz-add');
      await passage(tester, 86, 6, 17);
      await tap(tester, 'hifz-save');

      expect(find.byType(StudentProfileScreen), findsOneWidget);
      expect(findText('Nothing recorded today'), findsNothing);
      expect(findText('Sabaq · At-Tariq 6–17'), findsOneWidget);
      expect(findText('At-Tariq, ayah 17'), findsOneWidget);
      final item = container(tester)
          .read(studentsProvider)
          .value!
          .items
          .firstWhere((i) => i.student.id == 'user_bilal');
      expect(item.progress!.currentAyah, 17);
    });

    testWidgets('no card for a student I do not teach Hifz', (tester) async {
      await open(tester, AppRoutes.studentProfile('user_ibrahim'));
      expect(key('hifz-card'), findsNothing);
    });
  });

  group('quick class list', () {
    testWidgets("lists students with today's entries and adds more", (
      tester,
    ) async {
      await open(tester, AppRoutes.classDetail(Sessions.mondayHifzA));
      await tap(tester, 'session-tool-hifz');
      expect(find.byType(SessionHifzScreen), findsOneWidget);

      Finder inRow(String id, Finder f) =>
          find.descendant(of: key('hifz-student-$id'), matching: f);
      for (final id in ['yusuf', 'bilal', 'khadija', 'abdirahman']) {
        expect(key('hifz-student-user_$id'), findsOneWidget);
      }
      expect(
        inRow('user_yusuf', findText('Sabaq · Al-Muddaththir 1–20 · Good')),
        findsOneWidget,
      );

      await tap(tester, 'hifz-add-user_khadija');
      expect(findText('Khadija Farah'), findsOneWidget);
      await passage(tester, 78, 1, 16);
      await tap(tester, 'hifz-quality-good');
      await tap(tester, 'hifz-save');
      expect(find.byType(SessionHifzScreen), findsOneWidget);
      expect(
        inRow('user_khadija', findText('Sabaq · An-Naba 1–16 · Good')),
        findsOneWidget,
      );
    });

    testWidgets('only Hifz classes have the action', (tester) async {
      await open(tester, AppRoutes.classDetail(Sessions.mondayTajweed));
      expect(key('session-tool-attendance'), findsOneWidget);
      expect(key('session-tool-hifz'), findsNothing);
    });

    testWidgets('an earlier class shows and logs its own day', (tester) async {
      // Monday's class, opened on Wednesday.
      seedAt(DateTime.utc(2026, 12, 16, 10));
      await open(tester, AppRoutes.sessionHifz(Sessions.mondayHifzA));
      expect(findText('Hifz Juz 30 · Group A · Monday 14 Dec'), findsOneWidget);
      await tap(tester, 'hifz-add-user_khadija');
      expect(findText('Monday 14 Dec'), findsOneWidget);
      await passage(tester, 78, 1, 16);
      await tap(tester, 'hifz-save-another');
      // The next one is for the class's day too.
      expect(findText('Monday 14 Dec'), findsOneWidget);
      await passage(tester, 78, 17, 30);
      await tap(tester, 'hifz-save');
      expect(repo.creates.map((c) => c.date), ['2026-12-14', '2026-12-14']);
      expect(findText('Sabaq · An-Naba 17–30'), findsOneWidget);
    });

    testWidgets('older than 7 days: read-only', (tester) async {
      seedAt(DateTime.utc(2026, 12, 22, 10));
      await open(tester, AppRoutes.sessionHifz(Sessions.mondayHifzA));
      expect(key('hifz-read-only'), findsOneWidget);
      expect(key('hifz-add-user_khadija'), findsNothing);
      final entry = find.textContaining('Sabaq · ').first;
      await tester.longPress(entry);
      await tester.pumpAndSettle();
      expect(key('hifz-edit'), findsNothing);
    });

    testWidgets('a class still to come: read-only', (tester) async {
      await open(tester, AppRoutes.sessionHifz(Sessions.thursdayCover));
      expect(
        findText('Entries can be added on the day of the class.'),
        findsOneWidget,
      );
      expect(key('hifz-add-user_ibrahim'), findsNothing);
    });

    testWidgets('a substitute logs for the covered day, date fixed', (
      tester,
    ) async {
      seedAt(DateTime.utc(2026, 12, 18, 10));
      await open(tester, AppRoutes.classDetail(Sessions.thursdayCover));
      expect(key('session-tool-assessment'), findsNothing);
      await tap(tester, 'session-tool-hifz');
      await tap(tester, 'hifz-add-user_ibrahim');
      expect(findText('Ibrahim Noor'), findsOneWidget);
      await tap(tester, 'hifz-date');
      expect(key('hifz-date-0'), findsNothing);
      await passage(tester, 78, 1, 16);
      await tap(tester, 'hifz-save');
      expect(repo.creates.single.date, '2026-12-17');

      final entry = findText('Sabaq · An-Naba 1–16');
      await tester.longPress(entry);
      await tester.pumpAndSettle();
      await tap(tester, 'hifz-edit');
      await tap(tester, 'hifz-mistakes-more');
      await tap(tester, 'hifz-save');
      expect(repo.patches.single, {'mistakes': 1});
      expect(find.byType(SessionHifzScreen), findsOneWidget);
    });
  });

  group('history', () {
    testWidgets('grouped by day, newest first, more on scroll', (tester) async {
      await open(tester, AppRoutes.studentHifz('user_yusuf'), height: 844);
      final today = findText('Today · Monday 14 Dec');
      final yesterday = findText('Sunday 13 Dec');
      expect(today, findsOneWidget);
      expect(
        tester.getTopLeft(today).dy,
        lessThan(tester.getTopLeft(yesterday).dy),
      );
      // Today's sabaq sits under today, above yesterday.
      final sabaq = key('hifz-${latest('user_yusuf', HifzType.newPassage)}');
      expect(
        tester.getTopLeft(sabaq).dy,
        inInclusiveRange(
          tester.getTopLeft(today).dy,
          tester.getTopLeft(yesterday).dy,
        ),
      );

      await tester.scrollUntilVisible(
        findText('Tuesday 1 Dec'),
        400,
        scrollable: find
            .descendant(
              of: key('hifz-history'),
              matching: find.byType(Scrollable),
            )
            .first,
      );
      expect(repo.cursors.whereType<String>(), isNotEmpty);
    });

    testWidgets('type chips filter', (tester) async {
      await open(tester, AppRoutes.studentHifz('user_yusuf'), height: 844);
      expect(find.textContaining('Sabaq · '), findsWidgets);
      await tester.ensureVisible(key('hifz-filter-recentRevision'));
      await tap(tester, 'hifz-filter-recentRevision');
      expect(find.textContaining('Sabqi · '), findsWidgets);
      expect(find.textContaining('Sabaq · '), findsNothing);
    });

    testWidgets('long-press edits', (tester) async {
      final id = latest('user_yusuf', HifzType.newPassage);
      await open(tester, AppRoutes.studentHifz('user_yusuf'), height: 844);
      await tester.longPress(key('hifz-$id'));
      await tester.pumpAndSettle();
      await tap(tester, 'hifz-edit');
      expect(findText('Edit Hifz entry'), findsOneWidget);
      expect(key('hifz-save-another'), findsNothing);

      await tap(tester, 'hifz-mistakes-more');
      await tap(tester, 'hifz-quality-good'); // Clears it.
      await tap(tester, 'hifz-save');
      expect(repo.patches.single, {'mistakes': 1, 'quality': null});
      expect(find.byType(HifzHistoryScreen), findsOneWidget);
      expect(findText('Sabaq · Al-Muddaththir 1–20'), findsOneWidget);
    });

    testWidgets('long-press deletes after confirming; not after 7 days', (
      tester,
    ) async {
      final id = latest('user_yusuf', HifzType.newPassage);
      await open(tester, AppRoutes.studentHifz('user_yusuf'));
      await tester.longPress(key('hifz-$id'));
      await tester.pumpAndSettle();
      await tap(tester, 'hifz-delete');
      await tap(tester, 'hifz-delete-confirm');
      expect(key('hifz-$id'), findsNothing);
      expect(db.hifzRecords[id], isNull);

      final old = db.hifzRecords.values.firstWhere(
        (r) =>
            r.studentId == 'user_yusuf' &&
            r.type == HifzType.newPassage &&
            r.date == '2026-12-06',
      );
      await tester.ensureVisible(key('hifz-${old.id}'));
      await tester.longPress(key('hifz-${old.id}'));
      await tester.pumpAndSettle();
      expect(key('hifz-delete'), findsNothing);
    });
  });

  testWidgets('offline: queued and shown, sent once back online', (
    tester,
  ) async {
    repo.offline = true;
    await open(tester, AppRoutes.studentProfile('user_bilal'));
    await tap(tester, 'hifz-add');
    await passage(tester, 86, 6, 17);
    await tap(tester, 'hifz-save');

    expect(await store.all(), hasLength(1));
    expect(findText('Sabaq · At-Tariq 6–17'), findsOneWidget);
    // The snackbar and the waiting entry.
    expect(findText('Saved offline, will sync'), findsNWidgets(2));
    // Progress waits for the API.
    expect(findText('At-Tariq, ayah 5'), findsOneWidget);

    repo.offline = false;
    await container(tester).read(hifzSyncProvider.notifier).sync();
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
    expect(await store.all(), isEmpty);
    expect(repo.creates, hasLength(1));
    expect(findText('Saved offline, will sync'), findsNothing);
    expect(findText('Sabaq · At-Tariq 6–17'), findsOneWidget);
    expect(findText('At-Tariq, ayah 17'), findsOneWidget);
  });

  testWidgets('offline delete hides the entry; refused brings it back', (
    tester,
  ) async {
    final id = latest('user_yusuf', HifzType.newPassage);
    repo.offline = true;
    await open(tester, AppRoutes.studentHifz('user_yusuf'));
    await tester.longPress(key('hifz-$id'));
    await tester.pumpAndSettle();
    await tap(tester, 'hifz-delete');
    await tap(tester, 'hifz-delete-confirm');
    expect(key('hifz-$id'), findsNothing);
    expect((await store.all()).single.operation, HifzOperation.delete);

    repo
      ..offline = false
      ..failure = const ForbiddenFailure();
    await container(tester).read(hifzSyncProvider.notifier).sync();
    await tester.pumpAndSettle();
    expect(await store.all(), isEmpty);
    expect(key('hifz-$id'), findsOneWidget);
  });

  group('Arabic: translated, nothing cut off', () {
    testWidgets('form', (tester) async {
      await open(tester, newYusuf, locale: ar);
      await passage(tester, 78, 1, 41);
      expect(findText('حفظ جديد'), findsOneWidget);
      expect(findText('78. An-Naba · النبأ'), findsOneWidget);
      expect(findText('أدخل رقمًا من 1 إلى 40'), findsOneWidget);
      expect(tester.takeException(), isNull);
      expectNoTruncatedText(tester);
    });

    testWidgets('class list and history', (tester) async {
      await open(
        tester,
        AppRoutes.sessionHifz(Sessions.mondayHifzA),
        locale: ar,
      );
      expect(findText('جديد · المدثر 1–20 · جيد'), findsOneWidget);
      expectNoTruncatedText(tester);
      await push(tester, AppRoutes.studentHifz('user_yusuf'));
      expect(findText('سجل الحفظ'), findsOneWidget);
      expect(tester.takeException(), isNull);
      expectNoTruncatedText(tester);
    });
  });

  testWidgets('golden, English', (tester) async {
    await open(
      tester,
      AppRoutes.sessionHifz(Sessions.mondayHifzA),
      height: 844,
    );
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile(golden('session_hifz_en')),
    );
  });
}
