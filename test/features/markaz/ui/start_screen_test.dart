import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/auth/data/auth_repository.dart';
import 'package:al_riwaq/features/me/data/mock_me_repository.dart';
import 'package:al_riwaq/main.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/app_overrides.dart';
import '../../../helpers/golden.dart';
import '../../../helpers/mock_data.dart';
import '../../../helpers/pump_app.dart';
import '../../auth/auth_fakes.dart';

/// `GET /me` of someone whose token has no Markaz, until they get one.
class _Me extends MockMeRepository {
  new(super.db, this.auth) : super(latency: Duration.zero);

  final FakeAuth auth;
  List<Membership> memberships = const [];

  @override
  Future<Result<MeResponse>> getMe() async {
    final me = ok(await super.getMe());
    if (auth.activeMarkazId != null) return Ok(me);
    return Ok(
      me.copyWith(memberships: memberships, activeMarkaz: null, role: null),
    );
  }
}

void main() {
  late MockDb db;
  late FakeAuth auth;
  late _Me me;

  setUp(() {
    db = seededDb();
    auth = FakeAuth(userId: MockDb.tutorId);
    me = _Me(db, auth);
  });

  Future<void> open(WidgetTester tester, {Locale? locale}) async {
    tester.usePhoneSize();
    await tester.pumpFullApp([
      ...mockOverrides(db, now: mondayNow, me: me),
      authRepositoryProvider.overrideWithValue(auth),
    ], locale: locale);
  }

  Future<void> tap(WidgetTester tester, String key) async {
    await tester.ensureVisible(find.byKey(Key(key)));
    await tester.tap(find.byKey(Key(key)));
    await tester.pumpAndSettle();
  }

  testWidgets('without a Markaz: says so, and opens it once it is there', (
    tester,
  ) async {
    await open(tester);
    expect(find.text('No Markaz yet'), findsOneWidget);
    await tap(tester, 'start-check-again');
    expect(auth.switches, isEmpty);
    expect(find.text('No Markaz yet'), findsOneWidget);

    me.memberships = [db.membership];
    await tap(tester, 'start-check-again');
    expect(auth.switches, [MockDb.markazId]);
    expect(find.text('Assalamu alaikum, Ustadh Ahmed'), findsOneWidget);
  });

  testWidgets('someone who belongs to a Markaz goes straight in', (
    tester,
  ) async {
    me.memberships = [db.membership];
    await open(tester);
    expect(auth.switches, [MockDb.markazId]);
    expect(find.text('Assalamu alaikum, Ustadh Ahmed'), findsOneWidget);
  });

  testWidgets('no longer in the Markaz of the token: says there is none', (
    tester,
  ) async {
    auth.activeMarkazId = 'org_gone';
    final removed = _RemovedMe(db);
    tester.usePhoneSize();
    await tester.pumpFullApp([
      ...mockOverrides(db, now: mondayNow, me: removed),
      authRepositoryProvider.overrideWithValue(auth),
    ]);
    expect(find.text('No Markaz yet'), findsOneWidget);
  });

  testWidgets('can sign out', (tester) async {
    await open(tester);
    await tap(tester, 'start-sign-out');
    expect(find.byKey(const Key('sign-in-identifier')), findsOneWidget);
  });

  for (final locale in [en, ar]) {
    testWidgets('looks right in ${locale.languageCode}', (tester) async {
      await open(tester, locale: locale);
      expectNoTruncatedText(tester);
      await expectLater(
        find.byType(AlRiwaqApp),
        matchesGoldenFile(golden(locale == ar ? 'no_markaz_ar' : 'no_markaz')),
      );
    });
  }
}

class _RemovedMe extends MockMeRepository {
  new(super.db) : super(latency: Duration.zero);

  @override
  Future<Result<MeResponse>> getMe() async => Ok(
    ok(await super.getMe())
        .copyWith(memberships: const [], activeMarkaz: null, role: null),
  );
}
