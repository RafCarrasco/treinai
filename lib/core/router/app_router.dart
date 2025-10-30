import 'package:go_router/go_router.dart';
import 'package:treinai/features/admin/exercises_admin_page.dart';
import 'package:treinai/features/admin/plans_admin_page.dart';
import 'package:treinai/features/admin/workouts_admin_page.dart';
import 'package:treinai/features/auth/login_page.dart';
import 'package:treinai/features/auth/register_page.dart';
import 'package:treinai/features/dashboard/dashboard_page.dart';
import 'package:treinai/features/history/history_page.dart';
import 'package:treinai/features/profile/profile_page.dart';
import 'package:treinai/features/workout/workout_page.dart';
import '../auth/auth_state.dart';

GoRouter buildRouter(AuthState auth) {
  return GoRouter(
    debugLogDiagnostics: false,
    initialLocation: '/auth',
    refreshListenable: auth,
    redirect: (ctx, state) {
      final isReady = auth.isReady;
      if (!isReady) return null;
      final user = auth.user;
      final role = auth.role;
      final loggingIn = state.matchedLocation.startsWith('/auth');

      if (user == null) {
        return loggingIn ? null : '/auth';
      }
      if (loggingIn) {
        return role == 'trainer' ? '/admin/workouts' : '/dashboard';
      }
      if (state.matchedLocation.startsWith('/admin') && role != 'trainer') {
        return '/dashboard';
      }
      return null;
    },
    routes: [
      GoRoute(
        path: '/auth',
        builder: (_, __) => const LoginPage(),
        routes: [
          GoRoute(path: 'register', builder: (_, __) => const RegisterPage()),
        ],
      ),
      GoRoute(path: '/dashboard', builder: (_, __) => const DashboardPage()),
      GoRoute(
        path: '/workout/:id',
        builder: (_, s) => WorkoutPage(id: s.pathParameters['id']!),
      ),
      GoRoute(path: '/history', builder: (_, __) => const HistoryPage()),
      GoRoute(path: '/profile', builder: (_, __) => const ProfilePage()),

      // Admin
      GoRoute(
        path: '/admin/exercises',
        builder: (_, __) => const ExercisesAdminPage(),
      ),
      GoRoute(
        path: '/admin/workouts',
        builder: (_, __) => const WorkoutsAdminPage(),
      ),
      GoRoute(path: '/admin/plans', builder: (_, __) => const PlansAdminPage()),
    ],
  );
}
