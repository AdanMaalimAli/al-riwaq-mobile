import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/core/router/app_router.dart';
import 'package:al_riwaq/features/assessments/data/pending_assessment_store.dart';
import 'package:al_riwaq/features/assessments/providers/assessment_sync.dart';
import 'package:al_riwaq/features/assessments/ui/assessment_form_screen.dart';
import 'package:al_riwaq/features/home/providers/home_notifier.dart';
import 'package:al_riwaq/features/home/ui/home_screen.dart';
import 'package:al_riwaq/features/students/ui/student_assessments_screen.dart';
import 'package:al_riwaq/features/students/ui/student_profile_screen.dart';
import 'package:al_riwaq/main.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/app_overrides.dart';
import '../../../helpers/golden.dart';
import '../../../helpers/pump_app.dart';
import '../assessment_fakes.dart';

void main() {
  late MockDb db;
  late ControlledAssessments repo;
  late InMemoryPendingAssessmentStore store;

  setUp(() {
    db = MockDb.seed(now: mondayNow);
    repo = ControlledAssessments(db);
    store = InMemoryPendingAssessmentStore();
  });

  Finder key(String k) => find.byKey(Key(k));

  ProviderContainer container(WidgetTester tester) =>
      ProviderScope.containerOf(tester.element(find.byType(AlRiwaqApp)));

  Future<void> push(WidgetTester tester, String location) async {
    container(tester).read(routerProvider).push<void>(location).ignore();
    await tester.pumpAndSettle();
  }

  /// The app on Home with a tall screen, so the whole form is built.
  Future<void> open(
    WidgetTester tester, {
    String? location,
    Locale? locale,
  }) async {
    tester.usePhoneSize();
    tester.view.physicalSize = const Size(390, 1700);
    await tester.pumpFullApp(
      mockOverrides(db, assessments: repo, pendingAssessments: store),
      locale: locale,
    );
    if (location != null) await push(tester, location);
  }

  Future<void> tap(WidgetTester tester, String k) async {
    await tester.tap(key(k));
    await tester.pumpAndSettle();
  }

  Future<void> type(WidgetTester tester, String k, String text) async {
    await tester.enterText(key(k), text);
    await tester.pumpAndSettle();
  }

  bool saveEnabled(WidgetTester tester) =>
      tester.widget<FilledButton>(key('assessment-save')).onPressed != null;

  Future<void> pickSurah(WidgetTester tester, String query, int n) async {
    await tap(tester, 'assessment-surah');
    await type(tester, 'sheet-search', query);
    await tap(tester, 'surah-$n');
  }

  final forYusuf = AppRoutes.newAssessment(studentId: 'user_yusuf');

  group('validation', () {
    testWidgets('Save needs a student, a type and a grade', (tester) async {
      await open(tester);
      // From Home's quick action.
      await tester.tap(findText('Assess'));
      await tester.pumpAndSettle();
      expect(find.byType(AssessmentFormScreen), findsOneWidget);
      expect(saveEnabled(tester), isFalse);

      await tap(tester, 'assessment-student');
      expect(key('pick-user_yusuf'), findsOneWidget);
      await type(tester, 'sheet-search', 'mary');
      expect(key('pick-user_yusuf'), findsNothing);
      await tap(tester, 'pick-user_maryam');
      expect(findText('Maryam Abdi'), findsOneWidget);
      expect(saveEnabled(tester), isFalse);

      await tap(tester, 'assessment-type-oral');
      expect(saveEnabled(tester), isFalse);
      await tap(tester, 'assessment-grade-good');
      expect(saveEnabled(tester), isTrue);
    });

    testWidgets('ayah range is checked against the surah', (tester) async {
      await open(tester, location: forYusuf);
      await tap(tester, 'assessment-type-recitation');
      await tap(tester, 'assessment-grade-good');
      expect(key('assessment-ayah-from'), findsNothing);
      await pickSurah(tester, 'mulk', 67);
      expect(findText('67. Al-Mulk · الملك'), findsOneWidget);

      await type(tester, 'assessment-ayah-to', '5');
      expect(findText('Enter the first ayah'), findsOneWidget);
      expect(saveEnabled(tester), isFalse);

      await type(tester, 'assessment-ayah-from', '10');
      expect(findText('Must not be before the first ayah'), findsOneWidget);
      expect(saveEnabled(tester), isFalse);

      await type(tester, 'assessment-ayah-to', '31');
      expect(findText('Enter 1 to 30'), findsOneWidget);
      expect(saveEnabled(tester), isFalse);

      // Arabic digits work too.
      await type(tester, 'assessment-ayah-to', '٣٠');
      expect(findText('Enter 1 to 30'), findsNothing);
      expect(saveEnabled(tester), isTrue);

      // A shorter surah: the same range no longer fits.
      await pickSurah(tester, '112', 112);
      expect(findText('Enter 1 to 4'), findsNWidgets(2));

      // No surah removes the ayat.
      await tap(tester, 'assessment-surah');
      await tap(tester, 'surah-none');
      expect(key('assessment-ayah-from'), findsNothing);
      expect(saveEnabled(tester), isTrue);
    });

    testWidgets('criteria show only for recitation and memorisation', (
      tester,
    ) async {
      await open(tester, location: forYusuf);
      expect(key('assessment-tajweed-1'), findsNothing);

      for (final (type, shown) in [
        ('recitation', true),
        ('written', false),
        ('memorisation', true),
        ('oral', false),
      ]) {
        await tap(tester, 'assessment-type-$type');
        expect(
          key('assessment-tajweed-1'),
          shown ? findsOneWidget : findsNothing,
          reason: type,
        );
      }
    });
  });

  group('save', () {
    testWidgets('creates it, says Saved, returns, and updates the profile and '
        'Home', (tester) async {
      await open(tester);
      final before = container(tester).read(homeProvider).value!.toAssessCount;
      // Aisha was last assessed more than 7 days ago.
      await push(tester, AppRoutes.studentProfile('user_aisha'));
      await tap(tester, 'student-see-all');
      await tap(tester, 'student-assessment-add');
      expect(findText('Aisha Mohamed'), findsOneWidget);

      await tap(tester, 'assessment-type-recitation');
      await pickSurah(tester, 'mulk', 67);
      await type(tester, 'assessment-ayah-from', '1');
      await type(tester, 'assessment-ayah-to', '15');
      await tap(tester, 'assessment-tajweed-4');
      await tap(tester, 'assessment-fluency-5');
      // The same score again clears it.
      await tap(tester, 'assessment-fluency-5');
      await tap(tester, 'assessment-grade-excellent');
      await type(tester, 'assessment-notes', ' Watch the madd ');
      await tap(tester, 'assessment-share');
      await tap(tester, 'assessment-save');

      final body = repo.creates.single;
      expect(body.studentId, 'user_aisha');
      expect(body.type, AssessmentType.recitation);
      expect((body.surah, body.ayahFrom, body.ayahTo), (67, 1, 15));
      expect(body.scores!.map((s) => (s.criterion, s.score)), [('tajweed', 4)]);
      expect(body.grade, Grade.excellent);
      expect(body.notes, 'Watch the madd');
      expect(body.sharedWithParent, isTrue);

      expect(find.byType(AssessmentFormScreen), findsNothing);
      expect(find.byType(StudentAssessmentsScreen), findsOneWidget);
      expect(findText('Saved'), findsOneWidget);
      expect(findText('Recitation · Al-Mulk 1–15'), findsOneWidget);

      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.byType(StudentProfileScreen), findsOneWidget);
      expect(findText('Recitation · Al-Mulk 1–15'), findsOneWidget);
      expect(
        container(tester).read(homeProvider).value!.toAssessCount,
        before - 1,
      );
    });

    testWidgets('from a class: its students and course', (tester) async {
      const session = 'session_class_tajweed_a_20261214';
      await open(tester, location: AppRoutes.newAssessment(sessionId: session));
      expect(
        findText('Tajweed Level 2 · Group A · Monday 14 Dec'),
        findsOneWidget,
      );
      await tap(tester, 'assessment-student');
      expect(key('pick-user_hafsa'), findsOneWidget);
      expect(key('pick-user_bilal'), findsNothing); // Hifz only.
      await tap(tester, 'pick-user_hafsa');
      await tap(tester, 'assessment-type-written');
      await tap(tester, 'assessment-grade-good');
      await tap(tester, 'assessment-save');

      expect(repo.creates.single.sessionId, session);
      expect(repo.creates.single.courseId, 'course_tajweed2');
      expect(repo.creates.single.scores, isEmpty);
    });

    testWidgets('a refused save keeps the form', (tester) async {
      repo.failure = const ServerFailure(code: 'INTERNAL', statusCode: 500);
      await open(tester, location: forYusuf);
      await tap(tester, 'assessment-type-oral');
      await tap(tester, 'assessment-grade-good');
      await tap(tester, 'assessment-save');

      expect(find.byType(SnackBar), findsOneWidget);
      expect(find.byType(AssessmentFormScreen), findsOneWidget);
      expect(saveEnabled(tester), isTrue);
      expect(await store.all(), isEmpty);
    });
  });

  group('edit', () {
    Assessment latest() =>
        db.assessments.values.firstWhere((a) => a.title == 'An-Naba revision');

    testWidgets('sends only what changed', (tester) async {
      final id = latest().id;
      await open(tester);
      await push(tester, AppRoutes.studentProfile('user_yusuf'));
      await tap(tester, 'assessment-$id');

      expect(findText('Edit assessment'), findsOneWidget);
      expect(findText('78. An-Naba · النبأ'), findsOneWidget);
      expect(saveEnabled(tester), isFalse);

      await tap(tester, 'assessment-grade-needsWork');
      await tap(tester, 'assessment-surah');
      await tap(tester, 'surah-none');
      await tap(tester, 'assessment-save');

      expect(repo.patches.single, {
        'grade': 'NEEDS_WORK',
        'surah': null,
        'ayahFrom': null,
        'ayahTo': null,
      });
      expect(latest().surah, isNull);
      expect(find.byType(StudentProfileScreen), findsOneWidget);
      expect(findText('Needs work'), findsOneWidget);
    });

    testWidgets('changing to Written removes the scores', (tester) async {
      await open(tester, location: AppRoutes.assessment(latest().id));
      await tap(tester, 'assessment-type-written');
      await tap(tester, 'assessment-save');
      expect(repo.patches.single, {'type': 'WRITTEN', 'scores': <dynamic>[]});
    });

    testWidgets("view only when I don't teach that course", (tester) async {
      final a = db.assessments.values.firstWhere(
        (a) => a.studentId == 'user_ibrahim',
      );
      // Omar teaches Ibrahim Hifz.
      db.assessments[a.id] = a.copyWith(courseId: 'course_hifz30');
      await open(tester, location: AppRoutes.assessment(a.id));

      expect(key('assessment-read-only'), findsOneWidget);
      expect(key('assessment-save'), findsNothing);
      await tap(tester, 'assessment-type-written');
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.byType(HomeScreen), findsOneWidget); // Nothing changed.
    });
  });

  group('offline', () {
    testWidgets('a new one is queued, shown, and sent once back online', (
      tester,
    ) async {
      repo.offline = true;
      await open(tester);
      final before = container(tester).read(homeProvider).value!.toAssessCount;
      await push(tester, AppRoutes.studentProfile('user_aisha'));
      await push(tester, AppRoutes.newAssessment(studentId: 'user_aisha'));
      await tap(tester, 'assessment-type-written');
      await tap(tester, 'assessment-grade-good');
      await tap(tester, 'assessment-save');

      expect(find.byType(StudentProfileScreen), findsOneWidget);
      // The snackbar and the waiting row.
      expect(findText('Saved offline, will sync'), findsNWidgets(2));
      expect(await store.all(), hasLength(1));
      expect(
        container(tester).read(homeProvider).value!.toAssessCount,
        before - 1,
      );

      await tester.pump(const Duration(seconds: 5));
      await tester.pumpAndSettle();
      final sync = container(tester).read(assessmentSyncProvider.notifier);
      await sync.sync();
      expect(await store.all(), hasLength(1));

      repo.offline = false;
      await sync.sync();
      await sync.sync();
      await tester.pumpAndSettle();
      expect(await store.all(), isEmpty);
      expect(repo.creates, hasLength(1));
      expect(findText('Saved offline, will sync'), findsNothing);
      expect(findText('Written'), findsOneWidget);
    });

    testWidgets('edits join the queued one; a refused one is dropped', (
      tester,
    ) async {
      final a = db.assessments.values.firstWhere(
        (a) => a.title == 'An-Naba revision',
      );
      repo.offline = true;
      await open(tester, location: AppRoutes.assessment(a.id));
      await tap(tester, 'assessment-grade-good');
      await tap(tester, 'assessment-save');

      await push(tester, AppRoutes.assessment(a.id));
      expect(saveEnabled(tester), isFalse); // The queued grade is loaded.
      await type(tester, 'assessment-notes', 'Better');
      await tap(tester, 'assessment-save');
      final queued = (await store.all()).single;
      expect(queued.patch.toJson(), {'grade': 'GOOD', 'notes': 'Better'});

      repo
        ..offline = false
        ..failure = const ForbiddenFailure();
      await container(tester).read(assessmentSyncProvider.notifier).sync();
      expect(await store.all(), isEmpty);
      expect(db.assessments[a.id]!.grade, a.grade);
    });
  });

  testWidgets('leaving with unsaved changes asks first', (tester) async {
    await open(tester, location: forYusuf);
    // Untouched (the student was filled in): leaves at once.
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.byType(AssessmentFormScreen), findsNothing);

    await push(tester, forYusuf);
    await tap(tester, 'assessment-type-oral');
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(findText('Discard changes?'), findsOneWidget);
    await tap(tester, 'discard-keep-editing');
    expect(find.byType(AssessmentFormScreen), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    await tap(tester, 'discard-confirm');
    expect(find.byType(AssessmentFormScreen), findsNothing);
    expect(repo.creates, isEmpty);
  });

  testWidgets('Arabic: translated, nothing cut off', (tester) async {
    await open(tester, location: forYusuf, locale: ar);
    await tap(tester, 'assessment-type-recitation');
    await pickSurah(tester, 'الملك', 67);
    await type(tester, 'assessment-ayah-from', '31');

    expect(findText('تقييم جديد'), findsOneWidget);
    expect(findText('أدخل رقمًا من 1 إلى 30'), findsOneWidget);
    expect(findText('دقة الحفظ'), findsOneWidget);
    expect(tester.takeException(), isNull);
    expectNoTruncatedText(tester);
  });

  testWidgets('golden, English', (tester) async {
    await open(tester, location: forYusuf);
    await tap(tester, 'assessment-type-recitation');
    await pickSurah(tester, 'mulk', 67);
    await type(tester, 'assessment-ayah-from', '1');
    await type(tester, 'assessment-ayah-to', '15');
    await tap(tester, 'assessment-tajweed-4');
    await tap(tester, 'assessment-grade-good');
    FocusManager.instance.primaryFocus?.unfocus();
    await tester.pumpAndSettle();
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile(golden('assessment_form_en')),
    );
  });
}
