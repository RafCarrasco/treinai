import 'package:go_router/go_router.dart';
import 'package:treinai/features/admin/exercises_admin_page.dart';
import 'package:treinai/features/admin/plans_admin_page.dart';
import 'package:treinai/features/admin/workouts_admin_page.dart';
import 'package:treinai/features/auth/auth_page.dart';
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
      final atAuth = state.matchedLocation.startsWith('/auth');

      // não logado -> força /auth
      if (user == null) return atAuth ? null : '/auth';

      // logado e na tela /auth -> joga para destino por role
      if (atAuth) return role == 'trainer' ? '/admin/workouts' : '/dashboard';

      // protege /admin
      if (state.matchedLocation.startsWith('/admin') && role != 'trainer') {
        return '/dashboard';
      }
      return null;
    },
    routes: [
      // /auth com query param ?tab=signup para abrir a aba de cadastro
      GoRoute(
        path: '/auth',
        builder: (_, state) {
          final t = state.uri.queryParameters['tab'];
          final initial = (t == 'signup') ? AuthTab.signup : AuthTab.login;
          return AuthPage(initialTab: initial);
        },
      ),
      GoRoute(path: '/dashboard', builder: (_, __) => const DashboardPage()),
      GoRoute(
        path: '/workout/:id',
        builder: (_, s) => WorkoutPage(id: s.pathParameters['id']!),
      ),
      GoRoute(path: '/history', builder: (_, __) => const HistoryPage()),
      GoRoute(path: '/profile', builder: (_, __) => const ProfilePage()),

      // Admin
      GoRoute(path: '/admin/exercises', builder: (_, __) => const ExercisesAdminPage()),
      GoRoute(path: '/admin/workouts',  builder: (_, __) => const WorkoutsAdminPage()),
      GoRoute(path: '/admin/plans',     builder: (_, __) => const PlansAdminPage()),
    ],
  );
}

