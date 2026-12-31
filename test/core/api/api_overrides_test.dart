import 'package:al_riwaq/core/api/api_overrides.dart';
import 'package:al_riwaq/core/config/app_config.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/mock/mock_repository.dart';
import 'package:al_riwaq/features/assessments/data/assessments_repository.dart';
import 'package:al_riwaq/features/attendance/data/attendance_repository.dart';
import 'package:al_riwaq/features/auth/data/auth_repository.dart';
import 'package:al_riwaq/features/chats/data/chat_repository.dart';
import 'package:al_riwaq/features/classes/data/classes_repository.dart';
import 'package:al_riwaq/features/courses/data/courses_repository.dart';
import 'package:al_riwaq/features/hifz/data/hifz_repository.dart';
import 'package:al_riwaq/features/library/data/library_repository.dart';
import 'package:al_riwaq/features/markaz/data/markaz_repository.dart';
import 'package:al_riwaq/features/me/data/me_repository.dart';
import 'package:al_riwaq/features/notifications/data/notifications_repository.dart';
import 'package:al_riwaq/features/people/data/people_repository.dart';
import 'package:al_riwaq/features/sessions/data/sessions_repository.dart';
import 'package:al_riwaq/features/students/data/students_repository.dart';
import 'package:al_riwaq/features/support/data/support_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../features/auth/auth_fakes.dart';

void main() {
  test('no mock data is left when the app uses the API', () {
    final auth = FakeAuth();
    final container = ProviderContainer(
      overrides: [
        appConfigProvider.overrideWithValue(
          const AppConfig(
            env: AppEnv.dev,
            apiBaseUrl: 'http://localhost',
            useMockData: false,
          ),
        ),
        mockDbProvider.overrideWith((ref) => fail('Used the mock database')),
        ...apiOverrides(auth),
      ],
    );
    addTearDown(container.dispose);
    expect(container.read(authRepositoryProvider), same(auth));
    for (final provider in <Provider<Object>>[
      meRepositoryProvider,
      markazRepositoryProvider,
      classesRepositoryProvider,
      coursesRepositoryProvider,
      peopleRepositoryProvider,
      sessionsRepositoryProvider,
      attendanceRepositoryProvider,
      studentsRepositoryProvider,
      assessmentsRepositoryProvider,
      hifzRepositoryProvider,
      chatRepositoryProvider,
      notificationsRepositoryProvider,
      libraryRepositoryProvider,
      supportRepositoryProvider,
    ]) {
      expect(container.read(provider), isNot(isA<MockRepository>()));
    }
  });
}
