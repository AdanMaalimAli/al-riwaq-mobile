import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/core/router/app_router.dart';
import 'package:al_riwaq/features/people/data/mock_people_repository.dart';
import 'package:al_riwaq/features/people/ui/invite_screen.dart';
import 'package:al_riwaq/features/people/ui/people_screen.dart';
import 'package:al_riwaq/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/app_overrides.dart';
import '../../helpers/golden.dart';
import '../../helpers/mock_data.dart';
import '../../helpers/open_route.dart';
import '../../helpers/pump_app.dart';

void main() {
  late MockDb db;
  late _People people;

  setUp(() {
    db = MockDb.seed(now: mondayNow);
    db.membership = db.membership.copyWith(role: MemberRole.owner);
    people = _People(db);
  });

  Finder key(String k) => find.byKey(Key(k));

  Future<void> open(WidgetTester tester, String route, {Locale? locale}) =>
      tester.openRoute(
        route,
        mockOverrides(db, people: people),
        locale: locale,
      );

  Future<void> type(WidgetTester tester, String email) async {
    await tester.enterText(key('invite-email'), email);
    await tester.pumpAndSettle();
  }

  bool canSend(WidgetTester tester) =>
      tester
          .widget<FilledButton>(
            find.descendant(
              of: key('invite-send'),
              matching: find.byType(FilledButton),
            ),
          )
          .onPressed !=
      null;

  Future<void> menu(WidgetTester tester, String id, String action) async {
    await tester.tapKey('invitation-menu-$id');
    await tester.tapKey('invitation-$action');
  }

  testWidgets('lists tutors, parents and open invitations', (tester) async {
    await open(tester, AppRoutes.people);
    expect(find.text('Omar Farah'), findsOneWidget);
    expect(find.textContaining('Owner · 3 classes'), findsOneWidget);

    await tester.tapKey('people-parents');
    expect(find.text('Ali Hassan'), findsOneWidget);
    expect(find.text('Yusuf Ali'), findsOneWidget, reason: 'the child');

    await tester.tapKey('people-invitations');
    expect(find.text('abdullahi.yusuf@example.com'), findsOneWidget);
    expect(find.text('Tutor · Expires 11 Jan'), findsOneWidget);
    expect(find.textContaining('Parent · Expired'), findsOneWidget);
  });

  testWidgets('a retry keeps its key; a changed invitation gets a new one', (
    tester,
  ) async {
    await open(tester, AppRoutes.people);
    await tester.tapKey('people-invite');
    expect(canSend(tester), isFalse);
    await type(tester, 'salma@');
    expect(canSend(tester), isFalse);
    await type(tester, ' Salma@example.com ');

    people.failure = const NetworkFailure();
    await tester.tapKey('invite-send');
    expect(find.textContaining('connection'), findsOneWidget);
    await tester.tapKey('invite-send');
    people.failure = null;
    await tester.tapKey('invite-role-student');
    await tester.tapKey('invite-send');

    expect(people.keys, hasLength(3));
    expect(people.keys[0], people.keys[1]);
    expect(people.keys[2], isNot(people.keys[1]));
    // Back on the list, on the invitations.
    expect(find.byType(InviteScreen), findsNothing);
    expect(find.text('salma@example.com'), findsOneWidget);
    expect(find.text('Student · Expires 13 Jan'), findsOneWidget);
    expect(db.pendingInvitations, hasLength(2));
  });

  testWidgets('a parent can be invited for a child', (tester) async {
    await open(tester, AppRoutes.invite(InvitedRole.parent));
    await type(tester, 'aunt@example.com');
    await tester.tapKey('invite-child');
    await tester.tapKey('pick-user_yusuf');
    await tester.tapKey('invite-send');
    expect(db.invitations.values.last.role, MemberRole.parent);
    expect(db.invitations.values.last.studentId, 'user_yusuf');
  });

  testWidgets('the child is not sent for another role', (tester) async {
    await open(tester, AppRoutes.invite(InvitedRole.parent));
    await type(tester, 'aunt@example.com');
    await tester.tapKey('invite-child');
    await tester.tapKey('pick-user_yusuf');
    await tester.tapKey('invite-role-student');
    await tester.tapKey('invite-send');
    expect(db.invitations.values.last.studentId, isNull);
  });

  testWidgets('says why an invitation is refused', (tester) async {
    await open(tester, AppRoutes.invite(InvitedRole.tutor));
    await type(tester, 'omar.farah@example.com');
    await tester.tapKey('invite-send');
    expect(find.textContaining('already a member'), findsOneWidget);

    // Omar and the pending one leave room for one more.
    await people.createInvitation(
      InvitationCreate(email: 'one@example.com', role: InvitedRole.tutor),
      idempotencyKey: 'one',
    );
    await type(tester, 'two@example.com');
    await tester.tapKey('invite-send');
    expect(find.textContaining('no room for another tutor'), findsOneWidget);
  });

  testWidgets('leaving with something typed asks first', (tester) async {
    await open(tester, AppRoutes.invite(InvitedRole.tutor));
    await type(tester, 'x');
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text("The invitation hasn't been sent."), findsOneWidget);
    await tester.tapKey('discard-confirm');
    expect(find.byType(InviteScreen), findsNothing);
  });

  testWidgets('an expired invitation is sent again, a pending one revoked', (
    tester,
  ) async {
    await open(tester, AppRoutes.invitations);
    await menu(tester, 'invitation_parent', 'resend');
    expect(find.text('Parent · Expires 13 Jan'), findsOneWidget);

    await menu(tester, 'invitation_tutor', 'revoke');
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(key('invitation-invitation_tutor'), findsOneWidget);
    await menu(tester, 'invitation_tutor', 'revoke');
    await tester.tapKey('revoke-confirm');
    expect(key('invitation-invitation_tutor'), findsNothing);
  });

  testWidgets('one accepted meanwhile leaves the list', (tester) async {
    await open(tester, AppRoutes.invitations);
    db.invitations.update(
      'invitation_tutor',
      (i) => i.copyWith(status: InvitationStatus.accepted),
    );
    await menu(tester, 'invitation_tutor', 'resend');
    expect(find.text('This invitation is no longer open.'), findsOneWidget);
    expect(key('invitation-invitation_tutor'), findsNothing);
  });

  testWidgets('links and unlinks a child', (tester) async {
    await open(tester, AppRoutes.people);
    await tester.tapKey('people-parents');
    await tester.tapKey('parent-user_ali_hassan');
    await tester.tapKey('parent-link');
    expect(key('pick-user_yusuf'), findsNothing, reason: 'linked already');
    await tester.tapKey('pick-user_maryam');
    expect(key('unlink-user_maryam'), findsOneWidget);

    await tester.tapKey('unlink-user_yusuf');
    await tester.tapKey('unlink-confirm');
    expect(key('unlink-user_yusuf'), findsNothing);
    expect(
      db.guardians
          .where((g) => g.parentId == 'user_ali_hassan')
          .map((g) => g.studentId),
      ['user_maryam'],
    );
  });

  testWidgets('opens from the home and from More', (tester) async {
    tester.usePhoneSize();
    await tester.pumpFullApp(mockOverrides(db));
    await tester.tapKey('owner-tutors');
    expect(key('tutor-${MockDb.otherTutorId}'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tapKey('owner-invitations');
    expect(key('invitation-invitation_tutor'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('More'));
    await tester.pumpAndSettle();
    await tester.tapKey('more-people');
    expect(find.byType(PeopleScreen), findsOneWidget);
  });

  test('is refused for a tutor', () async {
    db.membership = db.membership.copyWith(role: MemberRole.tutor);
    for (final result in <Result<Object?>>[
      await people.listTutors(),
      await people.listParents(),
      await people.listInvitations(),
      await people.revokeInvitation('invitation_tutor'),
    ]) {
      expect(
        result,
        isA<Err<Object?>>().having(
          (e) => e.failure,
          'failure',
          isA<ForbiddenFailure>(),
        ),
      );
    }
  });

  test('the same key makes one invitation', () async {
    final body = InvitationCreate(
      email: 'salma@example.com',
      role: InvitedRole.student,
    );
    final first = ok(await people.createInvitation(body, idempotencyKey: 'k'));
    final again = ok(await people.createInvitation(body, idempotencyKey: 'k'));
    expect(again.id, first.id);
  });

  for (final locale in [en, ar]) {
    testWidgets('looks right in ${locale.languageCode}', (tester) async {
      Future<void> matches(String name) async {
        expectNoTruncatedText(tester);
        await expectLater(
          find.byType(AlRiwaqApp),
          matchesGoldenFile(golden('${name}_${locale.languageCode}')),
        );
      }

      await open(tester, AppRoutes.people, locale: locale);
      await matches('people_tutors');
      await tester.tapKey('people-parents');
      await tester.tapKey('parent-user_ali_hassan');
      await matches('people_parent');
      await tester.tapAt(const Offset(20, 20));
      await tester.pumpAndSettle();
      await tester.tapKey('people-invitations');
      await matches('people_invitations');
      await tester.tapKey('people-invite');
      await tester.tapKey('invite-role-parent');
      await matches('invite');
    });
  }
}

class _People extends MockPeopleRepository {
  new(super.db) : super(latency: Duration.zero);

  Failure? failure;
  final keys = <String>[];

  @override
  Future<Result<Invitation>> createInvitation(
    InvitationCreate body, {
    required String idempotencyKey,
  }) async {
    keys.add(idempotencyKey);
    if (failure case final failure?) return Err(failure);
    return await super.createInvitation(body, idempotencyKey: idempotencyKey);
  }
}
