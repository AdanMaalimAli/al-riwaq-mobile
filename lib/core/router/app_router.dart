import 'package:al_riwaq/core/widgets/main_shell.dart';
import 'package:al_riwaq/features/chats/chats_screen.dart';
import 'package:al_riwaq/features/home/home_screen.dart';
import 'package:al_riwaq/features/more/more_screen.dart';
import 'package:al_riwaq/features/schedule/schedule_screen.dart';
import 'package:al_riwaq/features/students/students_screen.dart';
import 'package:go_router/go_router.dart';

/// Tutor app: five tabs, each keeps its own navigation stack.
final appRouter = GoRouter(
  initialLocation: '/home',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          MainShell(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/home',
              builder: (context, state) => const HomeScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/schedule',
              builder: (context, state) => const ScheduleScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/students',
              builder: (context, state) => const StudentsScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/chats',
              builder: (context, state) => const ChatsScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/more',
              builder: (context, state) => const MoreScreen(),
            ),
          ],
        ),
      ],
    ),
  ],
);
