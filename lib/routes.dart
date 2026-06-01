import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:agrigo/screens/login_page.dart';
import 'package:agrigo/screens/signup_page.dart';
import 'package:agrigo/screens/dashboard_page.dart';
import 'features/auth/presentation/providers/auth_provider.dart';

/// Provides a [GoRouter] instance configured with routes and authentication redirect logic.
final goRouterProvider = Provider<GoRouter>((ref) {
    final authAsync = ref.watch(authStateProvider);
    final userProfile = authAsync.asData?.value;

  return GoRouter(
    initialLocation: '/',
    redirect: (context, state) {
      final isLoggedIn = userProfile != null;
      final loggingIn = state.location == '/login' || state.location == '/signup';
      if (!isLoggedIn && !loggingIn) return '/login';
      if (isLoggedIn && loggingIn) return '/dashboard';
      return null;
    },
    routes: [
      GoRoute(
        path: '/',
        redirect: (context, state) => '/login',
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/signup',
        builder: (context, state) => const SignupPage(),
      ),
      GoRoute(
        path: '/dashboard',
        builder: (context, state) => const DashboardPage(),
      ),
    ],
  );
});

/// Simple dummy [Listenable] used when there is no auth state yet.
class _DummyListenable implements Listenable {
  @override
  void addListener(void Function() listener) {}

  @override
  void removeListener(void Function() listener) {}
}
