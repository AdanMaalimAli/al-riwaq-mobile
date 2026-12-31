import 'package:al_riwaq/core/api/api_client.dart';
import 'package:al_riwaq/core/api/unavailable_repositories.dart';
import 'package:al_riwaq/core/config/app_config.dart';
import 'package:al_riwaq/features/assessments/data/api_assessments_repository.dart';
import 'package:al_riwaq/features/assessments/data/assessments_repository.dart';
import 'package:al_riwaq/features/attendance/data/api_attendance_repository.dart';
import 'package:al_riwaq/features/attendance/data/attendance_repository.dart';
import 'package:al_riwaq/features/auth/data/auth_repository.dart';
import 'package:al_riwaq/features/chats/data/chat_repository.dart';
import 'package:al_riwaq/features/classes/data/api_classes_repository.dart';
import 'package:al_riwaq/features/classes/data/classes_repository.dart';
import 'package:al_riwaq/features/courses/data/api_courses_repository.dart';
import 'package:al_riwaq/features/courses/data/courses_repository.dart';
import 'package:al_riwaq/features/hifz/data/api_hifz_repository.dart';
import 'package:al_riwaq/features/hifz/data/hifz_repository.dart';
import 'package:al_riwaq/features/library/data/library_repository.dart';
import 'package:al_riwaq/features/markaz/data/api_markaz_repository.dart';
import 'package:al_riwaq/features/markaz/data/markaz_repository.dart';
import 'package:al_riwaq/features/me/data/api_me_repository.dart';
import 'package:al_riwaq/features/me/data/me_repository.dart';
import 'package:al_riwaq/features/me/providers/offline.dart';
import 'package:al_riwaq/features/notifications/data/notifications_repository.dart';
import 'package:al_riwaq/features/people/data/api_people_repository.dart';
import 'package:al_riwaq/features/people/data/people_repository.dart';
import 'package:al_riwaq/features/sessions/data/api_sessions_repository.dart';
import 'package:al_riwaq/features/sessions/data/sessions_repository.dart';
import 'package:al_riwaq/features/students/data/api_students_repository.dart';
import 'package:al_riwaq/features/students/data/students_repository.dart';
import 'package:al_riwaq/features/support/data/support_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';

final apiClientProvider = Provider<ApiClient>((ref) {
  final client = ApiClient(
    baseUrl: ref.watch(appConfigProvider).apiBaseUrl,
    token: ref.watch(authRepositoryProvider).token,
    onReached: ref.read(offlineProvider.notifier).report,
  );
  ref.onDispose(client.close);
  return client;
});

/// Replaces every mock when `USE_MOCK_DATA` is false. An area missing here
/// would show mock data to a real user.
List<Override> apiOverrides(AuthRepository auth) => [
  authRepositoryProvider.overrideWithValue(auth),
  meRepositoryProvider.overrideWith(
    (ref) => ApiMeRepository(ref.watch(apiClientProvider)),
  ),
  markazRepositoryProvider.overrideWith(
    (ref) => ApiMarkazRepository(ref.watch(apiClientProvider)),
  ),
  classesRepositoryProvider.overrideWith(
    (ref) => ApiClassesRepository(ref.watch(apiClientProvider)),
  ),
  coursesRepositoryProvider.overrideWith(
    (ref) => ApiCoursesRepository(ref.watch(apiClientProvider)),
  ),
  peopleRepositoryProvider.overrideWith(
    (ref) => ApiPeopleRepository(ref.watch(apiClientProvider)),
  ),
  sessionsRepositoryProvider.overrideWith(
    (ref) => ApiSessionsRepository(ref.watch(apiClientProvider)),
  ),
  attendanceRepositoryProvider.overrideWith(
    (ref) => ApiAttendanceRepository(ref.watch(apiClientProvider)),
  ),
  studentsRepositoryProvider.overrideWith(
    (ref) => ApiStudentsRepository(ref.watch(apiClientProvider)),
  ),
  assessmentsRepositoryProvider.overrideWith(
    (ref) => ApiAssessmentsRepository(ref.watch(apiClientProvider)),
  ),
  hifzRepositoryProvider.overrideWith(
    (ref) => ApiHifzRepository(ref.watch(apiClientProvider)),
  ),
  // Not in the API yet.
  chatRepositoryProvider.overrideWithValue(const UnavailableChatRepository()),
  notificationsRepositoryProvider.overrideWithValue(
    const UnavailableNotificationsRepository(),
  ),
  libraryRepositoryProvider.overrideWithValue(
    const UnavailableLibraryRepository(),
  ),
  supportRepositoryProvider.overrideWithValue(
    const UnavailableSupportRepository(),
  ),
];
