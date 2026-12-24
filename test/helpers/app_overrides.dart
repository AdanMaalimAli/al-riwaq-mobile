import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/retry.dart';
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
import 'package:al_riwaq/features/hifz/data/hifz_repository.dart';
import 'package:al_riwaq/features/hifz/data/mock_hifz_repository.dart';
import 'package:al_riwaq/features/hifz/data/pending_hifz_store.dart';
import 'package:al_riwaq/features/me/data/me_repository.dart';
import 'package:al_riwaq/features/me/data/mock_me_repository.dart';
import 'package:al_riwaq/features/notifications/data/mock_notifications_repository.dart';
import 'package:al_riwaq/features/notifications/data/notifications_repository.dart';
import 'package:al_riwaq/features/sessions/data/mock_sessions_repository.dart';
import 'package:al_riwaq/features/sessions/data/sessions_repository.dart';
import 'package:al_riwaq/features/students/data/mock_students_repository.dart';
import 'package:al_riwaq/features/students/data/students_repository.dart';
import 'package:al_riwaq/l10n/debug_locale.dart';
import 'package:al_riwaq/main.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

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
  MockChatRepository? chats,
  PendingMessageStore? pendingMessages,
}) => [
  mockDbProvider.overrideWithValue(db),
  clockProvider.overrideWithValue(clock ?? () => now ?? db.now),
  meRepositoryProvider.overrideWithValue(
    MockMeRepository(db, latency: latency),
  ),
  classesRepositoryProvider.overrideWithValue(
    MockClassesRepository(db, latency: latency),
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
    MockNotificationsRepository(db, latency: latency),
  ),
];

extension PumpFullApp on WidgetTester {
  /// The whole app (router, tabs, theme) as in main(), with [overrides].
  Future<void> pumpFullApp(
    List<Override> overrides, {
    Locale? locale,
    bool settle = true,
  }) async {
    await pumpWidget(
      ProviderScope(
        retry: appRetry,
        overrides: overrides,
        child: const AlRiwaqApp(),
      ),
    );
    if (locale != null) {
      ProviderScope.containerOf(element(find.byType(AlRiwaqApp)))
          .read(debugLocaleProvider.notifier)
          .set(locale);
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
