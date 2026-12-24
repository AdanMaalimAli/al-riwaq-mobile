import 'package:al_riwaq/core/widgets/main_shell.dart';
import 'package:al_riwaq/features/assessments/ui/new_assessment_screen.dart';
import 'package:al_riwaq/features/attendance/ui/attendance_screen.dart';
import 'package:al_riwaq/features/chats/chats_screen.dart';
import 'package:al_riwaq/features/home/ui/home_screen.dart';
import 'package:al_riwaq/features/more/more_screen.dart';
import 'package:al_riwaq/features/schedule/ui/schedule_screen.dart';
import 'package:al_riwaq/features/sessions/ui/new_session_screen.dart';
import 'package:al_riwaq/features/sessions/ui/session_detail_screen.dart';
import 'package:al_riwaq/features/students/ui/student_assessments_screen.dart';
import 'package:al_riwaq/features/students/ui/student_profile_screen.dart';
import 'package:al_riwaq/features/students/ui/students_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Route paths. Tabs use `context.go`; detail screens use `context.push`
/// so they sit on top of the tabs with a back arrow and no tab bar.
abstract final class AppRoutes {
  static const home = '/home';
  static const schedule = '/schedule';
  static const students = '/students';
  static const chats = '/chats';
  static const more = '/more';

  /// Owner only.
  static const newSession = '/schedule/new';

  static String classDetail(String sessionId) => '/sessions/$sessionId';
  static String attendance(String sessionId) =>
      '/sessions/$sessionId/attendance';

  static String studentProfile(String studentId) => '/students/$studentId';
  static String studentAssessments(String studentId) =>
      '/students/$studentId/assessments';

  static const _newAssessment = '/assessments/new';

  /// New assessment, for the students of [sessionId] when given.
  static String newAssessment([String? sessionId]) => sessionId == null
      ? _newAssessment
      : '$_newAssessment?sessionId=${Uri.encodeQueryComponent(sessionId)}';
}

/// Tutor app: five tabs, each keeps its own navigation stack, plus detail
/// screens pushed over them.
GoRouter createRouter() => GoRouter(
  initialLocation: AppRoutes.home,
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          MainShell(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.home,
              builder: (context, state) => const HomeScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.schedule,
              builder: (context, state) => const ScheduleScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.students,
              builder: (context, state) => const StudentsScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.chats,
              builder: (context, state) => const ChatsScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.more,
              builder: (context, state) => const MoreScreen(),
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: AppRoutes._newAssessment,
      builder: (context, state) => NewAssessmentScreen(
        sessionId: state.uri.queryParameters['sessionId'],
      ),
    ),
    GoRoute(
      path: AppRoutes.newSession,
      builder: (context, state) => const NewSessionScreen(),
    ),
    GoRoute(
      path: '/students/:studentId',
      builder: (context, state) =>
          StudentProfileScreen(studentId: state.pathParameters['studentId']!),
      routes: [
        GoRoute(
          path: 'assessments',
          builder: (context, state) => StudentAssessmentsScreen(
            studentId: state.pathParameters['studentId']!,
          ),
        ),
      ],
    ),
    GoRoute(
      path: '/sessions/:sessionId',
      builder: (context, state) =>
          SessionDetailScreen(sessionId: state.pathParameters['sessionId']!),
      routes: [
        GoRoute(
          path: 'attendance',
          builder: (context, state) =>
              AttendanceScreen(sessionId: state.pathParameters['sessionId']!),
        ),
      ],
    ),
  ],
);

/// One router per ProviderScope, so tests each get a fresh one.
final routerProvider = Provider<GoRouter>((ref) {
  final router = createRouter();
  ref.onDispose(router.dispose);
  return router;
});
