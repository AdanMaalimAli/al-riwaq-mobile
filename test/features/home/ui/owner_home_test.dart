import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/markaz/data/mock_markaz_repository.dart';
import 'package:al_riwaq/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/app_overrides.dart';
import '../../../helpers/golden.dart';
import '../../../helpers/pump_app.dart';

void main() {
  late MockDb db;

  setUp(() {
    db = MockDb.seed(now: mondayNow)..pendingInvitations = 1;
    db.membership = db.membership.copyWith(role: MemberRole.owner);
  });

  Finder inToday(String text) => find.descendant(
    of: find.byKey(const Key('owner-today')),
    matching: find.text(text),
  );

  testWidgets('shows the whole Markaz, not the tutor home', (tester) async {
    tester.usePhoneSize();
    await tester.pumpFullApp(mockOverrides(db));

    expect(find.byKey(const Key('home-content')), findsNothing);
    expect(find.byKey(const Key('home-next-class')), findsNothing);
    expect(find.text('Al-Noor Islamic Academy'), findsOneWidget);
    expect(inToday('TODAY · Monday 14 Dec'), findsOneWidget);
    expect(inToday('3 classes'), findsOneWidget);
    expect(inToday('Not started'), findsNothing);
    expect(find.text('1 invitation not answered yet'), findsOneWidget);

    await tester.scrollUntilVisible(find.text('12 days left in trial'), 200);
    expect(find.text('10 of 30'), findsOneWidget);
    expect(find.text('2 of 3'), findsOneWidget, reason: 'invitation included');
  });

  testWidgets("includes other tutors' classes, with their names", (
    tester,
  ) async {
    // Omar teaches one of today's classes; a tutor's home would leave it out.
    final id = db.sessions.values
        .firstWhere((s) => s.id == 'session_class_tajweed_a_20261214')
        .id;
    db.sessions[id] = db.sessions[id]!.copyWith(tutorId: MockDb.otherTutorId);
    await tester.pumpFullApp(mockOverrides(db));

    expect(inToday('3 classes'), findsOneWidget);
    final row = find.byKey(Key('home-session-$id'));
    await tester.scrollUntilVisible(row, 200);
    expect(
      find.descendant(of: row, matching: find.text('Omar Farah · 6 students')),
      findsOneWidget,
    );
  });

  testWidgets('a class nobody started stands out', (tester) async {
    // 21:30 in Nairobi: the two later classes were never started.
    await tester.pumpFullApp(
      mockOverrides(db, now: DateTime.utc(2026, 12, 14, 18, 30)),
    );
    expect(inToday('Not started'), findsOneWidget);
  });

  testWidgets('a new Markaz without classes or a plan', (tester) async {
    await tester.pumpFullApp(
      mockOverrides(
        db,
        now: DateTime.utc(2026, 12, 28, 13),
        markaz: _EmptyMarkaz(db),
      ),
    );
    expect(inToday('No classes'), findsOneWidget);
    expect(find.text("Today's classes"), findsNothing);
    await tester.scrollUntilVisible(
      find.text('No attendance in the last 30 days'),
      200,
    );
    expect(find.text('Your plan'), findsNothing);
  });

  testWidgets('students tile opens the Students tab', (tester) async {
    await tester.pumpFullApp(mockOverrides(db));
    await tester.tap(find.byKey(const Key('owner-students')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('students-content')), findsOneWidget);
    expect(find.text('My students'), findsNothing);
  });

  testWidgets('an error can be retried', (tester) async {
    final markaz = _EmptyMarkaz(db)..fail = true;
    await tester.pumpFullApp(mockOverrides(db, markaz: markaz));
    markaz.fail = false;
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('owner-home-content')), findsOneWidget);
  });

  for (final locale in [en, ar]) {
    testWidgets('looks right in ${locale.languageCode}', (tester) async {
      tester.view
        ..physicalSize = const Size(390, 1500)
        ..devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpFullApp(mockOverrides(db), locale: locale);
      expectNoTruncatedText(tester);
      await expectLater(
        find.byType(AlRiwaqApp),
        matchesGoldenFile(golden('owner_home_${locale.languageCode}')),
      );
    });
  }
}

/// A Markaz made a moment ago; refuses while [fail] is set.
class _EmptyMarkaz extends MockMarkazRepository {
  new(super.db) : super(latency: Duration.zero);

  bool fail = false;

  @override
  Future<Result<MarkazDashboard>> getDashboard() async => fail
      ? const Err(ServerFailure(code: 'INTERNAL', statusCode: 500))
      : Ok(
          MarkazDashboard(
            students: 0,
            tutors: 0,
            parents: 0,
            courses: 0,
            classes: 0,
            pendingInvitations: 0,
            sessionsToday: SessionsToday(
              scheduled: 0,
              live: 0,
              done: 0,
              cancelled: 0,
            ),
            attendedLast30Days: 0,
            markedLast30Days: 0,
            subscription: null,
          ),
        );
}
