import 'package:al_riwaq/core/data/local/device_settings.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/attendance/data/pending_attendance_store.dart';
import 'package:al_riwaq/features/auth/data/auth_repository.dart';
import 'package:al_riwaq/features/auth/providers/session_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/app_overrides.dart';
import '../../../helpers/mock_data.dart';
import '../auth_fakes.dart';

void main() {
  late FakeAuth auth;
  late DeviceSettings settings;
  late InMemoryPendingAttendanceStore queue;
  late SessionController session;

  setUp(() async {
    auth = FakeAuth(userId: 'user_1', activeMarkazId: 'org_1');
    settings = DeviceSettings.inMemory({
      SettingKey.lastUser: 'user_1',
      SettingKey.activeMarkaz: 'org_1',
    });
    queue = InMemoryPendingAttendanceStore();
    await queue.put('session_1', const []);
    final container = ProviderContainer(
      overrides: [
        ...mockOverrides(
          seededDb(),
          settings: settings,
          pendingAttendance: queue,
        ),
        authRepositoryProvider.overrideWithValue(auth),
      ],
    );
    addTearDown(container.dispose);
    session = container.read(sessionControllerProvider);
  });

  test('back after the session ran out: the queue is kept', () async {
    await session.signedIn();
    expect(await queue.all(), hasLength(1));
    expect(auth.switches, isEmpty);
  });

  test('back in another Markaz: returns to the one of the queue', () async {
    auth.activeMarkazId = 'org_2';
    await session.signedIn();
    expect(auth.activeMarkazId, 'org_1');
    expect(await queue.all(), hasLength(1));
  });

  test("someone else signs in: they never send the other's entries", () async {
    auth
      ..userId = 'user_2'
      ..activeMarkazId = null;
    await session.signedIn();
    expect(await queue.all(), isEmpty);
    expect(auth.switches, isEmpty);
    expect(settings[SettingKey.lastUser], 'user_2');
    expect(settings[SettingKey.activeMarkaz], isNull);
  });

  test('signing out forgets the user and their Markaz', () async {
    await session.signOut();
    expect(auth.isSignedIn, isFalse);
    expect(await queue.all(), isEmpty);
    expect(settings[SettingKey.lastUser], isNull);
    expect(settings[SettingKey.activeMarkaz], isNull);
  });

  test('a refused switch keeps the current Markaz', () async {
    auth.failure = const NetworkFailure();
    expect(await session.switchMarkaz('org_2'), isA<Err<void>>());
    expect(settings[SettingKey.activeMarkaz], 'org_1');
  });
}
