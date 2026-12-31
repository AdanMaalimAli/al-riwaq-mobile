import 'package:al_riwaq/core/app_scope.dart';
import 'package:al_riwaq/core/config/app_config.dart';
import 'package:al_riwaq/core/data/local/device_settings.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/time/clock.dart';
import 'package:al_riwaq/features/assessments/data/assessments_repository.dart';
import 'package:al_riwaq/features/assessments/data/mock_assessments_repository.dart';
import 'package:al_riwaq/features/assessments/data/pending_assessment_store.dart';
import 'package:al_riwaq/features/attendance/data/attendance_repository.dart';
import 'package:al_riwaq/features/attendance/data/mock_attendance_repository.dart';
import 'package:al_riwaq/features/attendance/data/pending_attendance_store.dart';
import 'package:al_riwaq/features/chats/data/chat_repository.dart';
import 'package:al_riwaq/features/chats/data/mock_chat_repository.dart';
import 'package:al_riwaq/features/chats/data/pending_message_store.dart';
import 'package:al_riwaq/features/classes/data/classes_repository.dart';
import 'package:al_riwaq/features/classes/data/mock_classes_repository.dart';
import 'package:al_riwaq/features/courses/data/courses_repository.dart';
import 'package:al_riwaq/features/courses/data/mock_courses_repository.dart';
import 'package:al_riwaq/features/hifz/data/hifz_repository.dart';
import 'package:al_riwaq/features/hifz/data/mock_hifz_repository.dart';
import 'package:al_riwaq/features/hifz/data/pending_hifz_store.dart';
import 'package:al_riwaq/features/library/data/library_repository.dart';
import 'package:al_riwaq/features/library/data/mock_library_repository.dart';
import 'package:al_riwaq/features/markaz/data/markaz_repository.dart';
import 'package:al_riwaq/features/markaz/data/mock_markaz_repository.dart';
import 'package:al_riwaq/features/me/data/me_repository.dart';
import 'package:al_riwaq/features/me/data/mock_me_repository.dart';
import 'package:al_riwaq/features/notifications/data/mock_notifications_repository.dart';
import 'package:al_riwaq/features/notifications/data/notifications_repository.dart';
import 'package:al_riwaq/features/people/data/mock_people_repository.dart';
import 'package:al_riwaq/features/people/data/people_repository.dart';
import 'package:al_riwaq/features/sessions/data/mock_sessions_repository.dart';
import 'package:al_riwaq/features/sessions/data/sessions_repository.dart';
import 'package:al_riwaq/features/settings/providers/app_version.dart';
import 'package:al_riwaq/features/settings/providers/language.dart';
import 'package:al_riwaq/features/students/data/mock_students_repository.dart';
import 'package:al_riwaq/features/students/data/students_repository.dart';
import 'package:al_riwaq/features/support/data/mock_support_repository.dart';
import 'package:al_riwaq/features/support/data/support_repository.dart';
import 'package:al_riwaq/main.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'pump_app.dart';

/// Monday 14 Dec 2026, 16:05 in Nairobi: Hifz A (06:30) is done, Tajweed
/// (16:30) starts in 25 minutes, Hifz B (18:00) is later.
final mondayNow = DateTime.utc(2026, 12, 14, 13, 5);

/// Every repository backed by one [db], a fixed clock (or [clock], to move
/// time in a test) and [latency]. Pass a repository to use it instead of
/// its mock.
List<Override> mockOverrides(
  MockDb db, {
  DateTime? now,
  DateTime Function()? clock,
  Duration latency = Duration.zero,
  SessionsRepository? sessions,
  StudentsRepository? students,
  AssessmentsRepository? assessments,
  AttendanceRepository? attendance,
  PendingAttendanceStore? pendingAttendance,
  PendingAssessmentStore? pendingAssessments,
  HifzRepository? hifz,
  PendingHifzStore? pendingHifz,
  DeviceSettings? settings,
  MockChatRepository? chats,
  PendingMessageStore? pendingMessages,
  NotificationsRepository? notifications,
  LibraryRepository? library,
  SupportRepository? support,
  MeRepository? me,
  MarkazRepository? markaz,
  CoursesRepository? courses,
  PeopleRepository? people,
  AppEnv env = AppEnv.prod,
}) => [
  appConfigProvider.overrideWithValue(
    AppConfig(env: env, apiBaseUrl: '', useMockData: true),
  ),
  mockDbProvider.overrideWithValue(db),
  deviceSettingsProvider.overrideWithValue(
    settings ?? DeviceSettings.inMemory(),
  ),
  appVersionProvider.overrideWith((ref) => '1.0.0 (1)'),
  clockProvider.overrideWithValue(clock ?? () => now ?? db.now),
  meRepositoryProvider.overrideWithValue(
    me ?? MockMeRepository(db, latency: latency),
  ),
  markazRepositoryProvider.overrideWithValue(
    markaz ?? MockMarkazRepository(db, latency: latency),
  ),
  classesRepositoryProvider.overrideWithValue(
    MockClassesRepository(db, latency: latency),
  ),
  coursesRepositoryProvider.overrideWithValue(
    courses ?? MockCoursesRepository(db, latency: latency),
  ),
  peopleRepositoryProvider.overrideWithValue(
    people ?? MockPeopleRepository(db, latency: latency),
  ),
  sessionsRepositoryProvider.overrideWithValue(
    sessions ?? MockSessionsRepository(db, latency: latency),
  ),
  attendanceRepositoryProvider.overrideWithValue(
    attendance ?? MockAttendanceRepository(db, latency: latency),
  ),
  pendingAttendanceStoreProvider.overrideWithValue(
    pendingAttendance ?? InMemoryPendingAttendanceStore(),
  ),
  libraryRepositoryProvider.overrideWithValue(
    library ?? MockLibraryRepository(db, latency: latency),
  ),
  supportRepositoryProvider.overrideWithValue(
    support ?? MockSupportRepository(db, latency: latency),
  ),
  // Disposed with the app, so no simulated reply outlives a test.
  chatRepositoryProvider.overrideWith((ref) {
    final repo = chats ?? MockChatRepository(db, latency: latency);
    ref.onDispose(repo.dispose);
    return repo;
  }),
  pendingMessageStoreProvider.overrideWithValue(
    pendingMessages ?? InMemoryPendingMessageStore(),
  ),
  hifzRepositoryProvider.overrideWithValue(
    hifz ?? MockHifzRepository(db, latency: latency),
  ),
  pendingHifzStoreProvider.overrideWithValue(
    pendingHifz ?? InMemoryPendingHifzStore(),
  ),
  pendingAssessmentStoreProvider.overrideWithValue(
    pendingAssessments ?? InMemoryPendingAssessmentStore(),
  ),
  studentsRepositoryProvider.overrideWithValue(
    students ?? MockStudentsRepository(db, latency: latency),
  ),
  assessmentsRepositoryProvider.overrideWithValue(
    assessments ?? MockAssessmentsRepository(db, latency: latency),
  ),
  notificationsRepositoryProvider.overrideWithValue(
    notifications ?? MockNotificationsRepository(db, latency: latency),
  ),
];

extension PumpFullApp on WidgetTester {
  /// The whole app (router, tabs, theme) as in main(), with [overrides].
  Future<void> pumpFullApp(
    List<Override> overrides, {
    Locale? locale,
    bool settle = true,
  }) async {
    await pumpWidget(AppScope(overrides: overrides, child: const AlRiwaqApp()));
    if (locale != null) {
      ProviderScope.containerOf(element(find.byType(AlRiwaqApp)))
          .read(languageProvider.notifier)
          .set(locale == ar ? AppLanguage.arabic : AppLanguage.english)
          .ignore();
    }
    if (settle) await pumpAndSettle();
  }

  /// Sets a 390×844 phone screen for this test.
  void usePhoneSize() {
    view
      ..physicalSize = const Size(390, 844)
      ..devicePixelRatio = 1;
    addTearDown(view.reset);
  }
}
