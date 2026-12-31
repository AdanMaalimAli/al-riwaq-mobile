import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/widgets/main_shell.dart';
import 'package:al_riwaq/features/assessments/ui/assessment_form_screen.dart';
import 'package:al_riwaq/features/attendance/ui/attendance_screen.dart';
import 'package:al_riwaq/features/auth/data/auth_repository.dart';
import 'package:al_riwaq/features/auth/ui/sign_in_screen.dart';
import 'package:al_riwaq/features/chats/ui/chats_screen.dart';
import 'package:al_riwaq/features/chats/ui/conversation_screen.dart';
import 'package:al_riwaq/features/classes/ui/class_group_screen.dart';
import 'package:al_riwaq/features/classes/ui/my_classes_screen.dart';
import 'package:al_riwaq/features/courses/ui/course_form_screen.dart';
import 'package:al_riwaq/features/courses/ui/courses_screen.dart';
import 'package:al_riwaq/features/hifz/ui/hifz_form_screen.dart';
import 'package:al_riwaq/features/hifz/ui/hifz_history_screen.dart';
import 'package:al_riwaq/features/hifz/ui/session_hifz_screen.dart';
import 'package:al_riwaq/features/home/ui/home_screen.dart';
import 'package:al_riwaq/features/library/ui/library_item_screen.dart';
import 'package:al_riwaq/features/library/ui/library_screen.dart';
import 'package:al_riwaq/features/markaz/ui/start_screen.dart';
import 'package:al_riwaq/features/more/ui/more_screen.dart';
import 'package:al_riwaq/features/notifications/ui/notifications_screen.dart';
import 'package:al_riwaq/features/people/ui/invite_screen.dart';
import 'package:al_riwaq/features/people/ui/people_screen.dart';
import 'package:al_riwaq/features/schedule/ui/schedule_screen.dart';
import 'package:al_riwaq/features/search/ui/search_screen.dart';
import 'package:al_riwaq/features/sessions/ui/new_session_screen.dart';
import 'package:al_riwaq/features/sessions/ui/session_detail_screen.dart';
import 'package:al_riwaq/features/settings/ui/settings_screen.dart';
import 'package:al_riwaq/features/students/ui/student_assessments_screen.dart';
import 'package:al_riwaq/features/students/ui/student_profile_screen.dart';
import 'package:al_riwaq/features/students/ui/students_screen.dart';
import 'package:al_riwaq/features/support/ui/contact_support_screen.dart';
import 'package:al_riwaq/features/support/ui/help_screen.dart';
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

  static const signIn = '/sign-in';

  /// Signed in without an active Markaz.
  static const start = '/start';
  static const myClasses = '/classes';
  static String classGroup(String classGroupId) => '/classes/$classGroupId';
  static const library = '/library';
  static String libraryItem(String itemId) => '/library/$itemId';
  static const search = '/search';
  static const notifications = '/notifications';
  static const settings = '/settings';
  static const help = '/help';
  static const contactSupport = '/help/contact';

  /// Owner only.
  static const courses = '/courses';
  static const newCourse = '/courses/new';
  static String course(String courseId) => '/courses/$courseId';

  /// Owner only.
  static const people = '/people';
  static const invitations = '/people?tab=invitations';
  static String invite(InvitedRole role) => '/people/invite?role=${role.name}';

  /// Owner only.
  static const newSession = '/schedule/new';

  static String conversation(String conversationId) => '/chats/$conversationId';

  static String classDetail(String sessionId) => '/sessions/$sessionId';
  static String attendance(String sessionId) =>
      '/sessions/$sessionId/attendance';

  static String studentProfile(String studentId) => '/students/$studentId';
  static String studentAssessments(String studentId) =>
      '/students/$studentId/assessments';

  static String studentHifz(String studentId) => '/students/$studentId/hifz';

  /// [sessionId]: opened from a class, for the class's day.
  static String newHifz(String studentId, {String? sessionId}) =>
      editHifz(studentId, 'new', sessionId: sessionId);
  static String editHifz(
    String studentId,
    String recordId, {
    String? sessionId,
  }) =>
      '/students/$studentId/hifz/$recordId'
      '${sessionId == null ? '' : '?sessionId=$sessionId'}';

  /// Quick Hifz list of a class.
  static String sessionHifz(String sessionId) => '/sessions/$sessionId/hifz';

  static const _newAssessment = '/assessments/new';

  /// New assessment, with the student or the class filled in when given.
  static String newAssessment({String? studentId, String? sessionId}) {
    final query = {'studentId': ?studentId, 'sessionId': ?sessionId};
    return Uri(
      path: _newAssessment,
      queryParameters: query.isEmpty ? null : query,
    ).toString();
  }

  /// View and edit.
  static String assessment(String assessmentId) => '/assessments/$assessmentId';
}

/// Tutor app: five tabs, each keeps its own navigation stack, plus detail
/// screens pushed over them.
GoRouter createRouter({
  bool signedIn = true,
  bool hasMarkaz = true,
}) => GoRouter(
  initialLocation: switch ((signedIn, hasMarkaz)) {
    (false, _) => AppRoutes.signIn,
    (true, false) => AppRoutes.start,
    (true, true) => AppRoutes.home,
  },
  // Signing in or out and switching Markaz start the app over (AppScope), so
  // these can't change.
  redirect: (context, state) {
    final here = state.matchedLocation;
    if (!signedIn) return here == AppRoutes.signIn ? null : AppRoutes.signIn;
    if (!hasMarkaz) return here == AppRoutes.start ? null : AppRoutes.start;
    return here == AppRoutes.signIn ? AppRoutes.home : null;
  },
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
      path: AppRoutes.signIn,
      builder: (context, state) => const SignInScreen(),
    ),
    GoRoute(
      path: AppRoutes.start,
      builder: (context, state) => const StartScreen(),
    ),
    GoRoute(
      path: AppRoutes.myClasses,
      builder: (context, state) => const MyClassesScreen(),
      routes: [
        GoRoute(
          path: ':classGroupId',
          builder: (context, state) => ClassGroupScreen(
            classGroupId: state.pathParameters['classGroupId']!,
          ),
        ),
      ],
    ),
    GoRoute(
      path: AppRoutes.courses,
      builder: (context, state) => const CoursesScreen(),
      routes: [
        GoRoute(
          path: 'new',
          builder: (context, state) => const CourseFormScreen(),
        ),
        // After 'new', which would match too.
        GoRoute(
          path: ':courseId',
          builder: (context, state) =>
              CourseFormScreen(courseId: state.pathParameters['courseId']),
        ),
      ],
    ),
    GoRoute(
      path: AppRoutes.people,
      builder: (context, state) => PeopleScreen(
        tab:
            PeopleTab.values.asNameMap()[state.uri.queryParameters['tab']] ??
            PeopleTab.tutors,
      ),
      routes: [
        GoRoute(
          path: 'invite',
          builder: (context, state) => InviteScreen(
            role:
                InvitedRole.values
                    .asNameMap()[state.uri.queryParameters['role']] ??
                InvitedRole.tutor,
          ),
        ),
      ],
    ),
    GoRoute(
      path: AppRoutes.library,
      builder: (context, state) => const LibraryScreen(),
      routes: [
        GoRoute(
          path: ':itemId',
          builder: (context, state) =>
              LibraryItemScreen(itemId: state.pathParameters['itemId']!),
        ),
      ],
    ),
    GoRoute(
      path: AppRoutes.search,
      builder: (context, state) => const SearchScreen(),
    ),
    GoRoute(
      path: AppRoutes.notifications,
      builder: (context, state) => const NotificationsScreen(),
    ),
    GoRoute(
      path: AppRoutes.settings,
      builder: (context, state) => const SettingsScreen(),
    ),
    GoRoute(
      path: AppRoutes.help,
      builder: (context, state) => const HelpScreen(),
      routes: [
        GoRoute(
          path: 'contact',
          builder: (context, state) => const ContactSupportScreen(),
        ),
      ],
    ),
    GoRoute(
      path: AppRoutes._newAssessment,
      builder: (context, state) => AssessmentFormScreen(
        studentId: state.uri.queryParameters['studentId'],
        sessionId: state.uri.queryParameters['sessionId'],
      ),
    ),
    // After /assessments/new, which would match too.
    GoRoute(
      path: '/assessments/:assessmentId',
      builder: (context, state) => AssessmentFormScreen(
        assessmentId: state.pathParameters['assessmentId'],
      ),
    ),
    GoRoute(
      path: AppRoutes.newSession,
      builder: (context, state) => const NewSessionScreen(),
    ),
    // Beside the tabs, so it covers the tab bar.
    GoRoute(
      path: '/chats/:conversationId',
      builder: (context, state) => ConversationScreen(
        conversationId: state.pathParameters['conversationId']!,
      ),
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
        GoRoute(
          path: 'hifz',
          builder: (context, state) =>
              HifzHistoryScreen(studentId: state.pathParameters['studentId']!),
          routes: [
            GoRoute(
              path: 'new',
              builder: (context, state) => HifzFormScreen(
                studentId: state.pathParameters['studentId']!,
                sessionId: state.uri.queryParameters['sessionId'],
              ),
            ),
            // After 'new', which would match too.
            GoRoute(
              path: ':recordId',
              builder: (context, state) => HifzFormScreen(
                studentId: state.pathParameters['studentId']!,
                recordId: state.pathParameters['recordId'],
                sessionId: state.uri.queryParameters['sessionId'],
              ),
            ),
          ],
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
        GoRoute(
          path: 'hifz',
          builder: (context, state) =>
              SessionHifzScreen(sessionId: state.pathParameters['sessionId']!),
        ),
      ],
    ),
  ],
);

/// One router per ProviderScope, so tests each get a fresh one.
final routerProvider = Provider<GoRouter>((ref) {
  final auth = ref.watch(authRepositoryProvider);
  final router = createRouter(
    signedIn: auth.isSignedIn,
    hasMarkaz: auth.activeMarkazId != null,
  );
  ref.onDispose(router.dispose);
  return router;
});
