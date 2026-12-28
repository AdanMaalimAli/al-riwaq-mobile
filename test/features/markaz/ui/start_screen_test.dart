import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/auth/data/auth_repository.dart';
import 'package:al_riwaq/features/markaz/data/mock_markaz_repository.dart';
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

class _Markaz extends MockMarkazRepository {
  new(super.db) : super(latency: Duration.zero);

  Failure? failure;
  final bodies = <MarkazCreate>[];
  final keys = <String>[];

  @override
  Future<Result<MarkazDetail>> createMarkaz(
    MarkazCreate body, {
    required String idempotencyKey,
  }) async {
    bodies.add(body);
    keys.add(idempotencyKey);
    if (failure case final failure?) return Err(failure);
    return await super.createMarkaz(body, idempotencyKey: idempotencyKey);
  }
}

void main() {
  late MockDb db;
  late FakeAuth auth;
  late _Me me;
  late _Markaz markaz;

  setUp(() {
    db = seededDb();
    auth = FakeAuth(userId: MockDb.tutorId);
    me = _Me(db, auth);
    markaz = _Markaz(db);
  });

  Future<void> open(WidgetTester tester, {Locale? locale}) async {
    tester.usePhoneSize();
    await tester.pumpFullApp([
      ...mockOverrides(db, now: mondayNow, me: me, markaz: markaz),
      authRepositoryProvider.overrideWithValue(auth),
    ], locale: locale);
  }

  Future<void> tap(WidgetTester tester, String key) async {
    await tester.ensureVisible(find.byKey(Key(key)));
    await tester.tap(find.byKey(Key(key)));
    await tester.pumpAndSettle();
  }

  Future<void> type(WidgetTester tester, String key, String text) async {
    await tester.enterText(find.byKey(Key(key)), text);
    await tester.pumpAndSettle();
  }

  testWidgets('creates a Markaz, makes it active and opens Home', (
    tester,
  ) async {
    await open(tester);
    await tap(tester, 'markaz-create');
    expect(markaz.bodies, isEmpty, reason: 'It needs a name');

    await type(tester, 'markaz-name', ' Dar Al-Huda ');
    await tap(tester, 'markaz-create');
    expect(
      markaz.bodies.single,
      MarkazCreate(
        name: 'Dar Al-Huda',
        country: 'KE',
        timezone: 'Africa/Nairobi',
        currency: 'KES',
      ),
    );
    expect(auth.switches, [MockDb.secondMarkazId]);
    expect(find.text('Ustadh Ahmed'), findsOneWidget);
  });

  testWidgets('the country sets the time zone, which can be changed', (
    tester,
  ) async {
    await open(tester);
    await type(tester, 'markaz-name', 'Dar Al-Huda');
    await tap(tester, 'markaz-country');
    await type(tester, 'sheet-search', 'somal');
    await tap(tester, 'country-SO');
    expect(find.text('Africa/Mogadishu'), findsOneWidget);

    await tap(tester, 'markaz-timezone');
    await type(tester, 'sheet-search', 'addis');
    await tap(tester, 'zone-Africa/Addis_Ababa');
    await tap(tester, 'markaz-create');
    expect(markaz.bodies.single.country, 'SO');
    expect(markaz.bodies.single.timezone, 'Africa/Addis_Ababa');
    expect(markaz.bodies.single.currency, 'SOS');
  });

  testWidgets('trying again never makes a second Markaz', (tester) async {
    markaz.failure = const NetworkFailure();
    await open(tester);
    await type(tester, 'markaz-name', 'Dar Al-Huda');
    await tap(tester, 'markaz-create');
    expect(find.textContaining('connection'), findsOneWidget);

    // Created this time, but it can't be opened yet.
    markaz.failure = null;
    auth.failure = const NetworkFailure();
    await tap(tester, 'markaz-create');
    expect(markaz.keys, hasLength(2));
    expect(markaz.keys.toSet(), hasLength(1));

    auth.failure = null;
    await tap(tester, 'markaz-create');
    expect(markaz.keys, hasLength(2));
    expect(find.text('Ustadh Ahmed'), findsOneWidget);
  });

  testWidgets('someone who belongs to a Markaz goes straight in', (
    tester,
  ) async {
    me.memberships = [db.membership];
    await open(tester);
    expect(auth.switches, [MockDb.markazId]);
    expect(find.text('Ustadh Ahmed'), findsOneWidget);
  });

  testWidgets('no longer in the Markaz of the token: choose again', (
    tester,
  ) async {
    auth.activeMarkazId = 'org_gone';
    final removed = _RemovedMe(db);
    tester.usePhoneSize();
    await tester.pumpFullApp([
      ...mockOverrides(db, now: mondayNow, me: removed, markaz: markaz),
      authRepositoryProvider.overrideWithValue(auth),
    ]);
    expect(find.byKey(const Key('markaz-name')), findsOneWidget);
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
        matchesGoldenFile(
          golden(locale == ar ? 'create_markaz_ar' : 'create_markaz'),
        ),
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
