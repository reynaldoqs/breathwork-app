import 'package:ai_breathing_app/common/widgets/organisms/main_scaffold.dart';
import 'package:ai_breathing_app/core/providers/auth_provider.dart';
import 'package:ai_breathing_app/features/ai_breathwork_generator/presentation/screens/ai_breathwork_creation.dart';
import 'package:ai_breathing_app/features/auth/presentation/screens/signup_screen.dart';
import 'package:ai_breathing_app/features/breathwork/presentation/screens/breathwork_screen.dart';
import 'package:ai_breathing_app/features/settings/presentation/screens/settings_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/onboarding/presentation/screens/onboarding_screen.dart';
import '../../features/auth/presentation/screens/signin_screen.dart';
import '../../features/home/presentation/home_screen.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();

// @TODO: check if there is a way to implement ChangeNotifier directly in authProvider
class _GoRouterRefreshListenable extends ChangeNotifier {
  _GoRouterRefreshListenable(this._ref) {
    _ref.listen<AuthState>(authProvider, (previous, next) {
      if (previous?.isAuthenticated != next.isAuthenticated) {
        notifyListeners();
      }
    });
  }

  final Ref _ref;
}

final appRouterProvider = Provider<GoRouter>((ref) {
  final listenable = _GoRouterRefreshListenable(ref);
  bool isDuplicate = false;
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/onboarding',
    refreshListenable: listenable,
    redirect: (context, state) {
      final authState = listenable._ref.read(authProvider);
      final isLoggedIn = authState.isAuthenticated;
      if (isLoggedIn && !isDuplicate) {
        isDuplicate = true;
        return '/home';
      }
      if (!isLoggedIn && isDuplicate) {
        isDuplicate = false;
        return '/onboarding';
      }
      return null;
    },
    routes: [
      GoRoute(
        path: '/onboarding',
        name: 'onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/signin',
        name: 'signin',
        builder: (context, state) => const SignInScreen(),
      ),
      GoRoute(
        path: '/signup',
        name: 'signup',
        builder: (context, state) => const SignupScreen(),
      ),
      _bottomNavigationRouteBuilder(),
      GoRoute(
        path: '/breathwork',
        name: 'breathwork',
        builder: (context, state) => BreathworkScreen(),
      ),
      GoRoute(
        path: '/ai-breathwork-creation',
        name: 'ai-breathwork-creation',
        builder: (context, state) => const AiBreathworkCreationScreen(),
      ),
    ],
  );
});

StatefulShellRoute _bottomNavigationRouteBuilder() {
  return StatefulShellRoute.indexedStack(
    builder: (context, state, navigationShell) {
      return MainScaffold(navigationShell);
    },
    branches: [
      StatefulShellBranch(
        routes: [
          GoRoute(
            path: '/home',
            name: 'home',
            builder: (context, state) => HomeScreen(),
          ),
        ],
      ),
      StatefulShellBranch(
        routes: [
          GoRoute(
            path: '/breathing',
            name: 'breathing',
            builder: (context, state) =>
                const Scaffold(body: Center(child: Text('Breathing Practice'))),
          ),
        ],
      ),
      StatefulShellBranch(
        routes: [
          GoRoute(
            path: '/analytics',
            name: 'analytics',
            builder: (context, state) =>
                const Scaffold(body: Center(child: Text('Analytics'))),
          ),
        ],
      ),
      StatefulShellBranch(
        routes: [
          GoRoute(
            path: '/settings',
            name: 'settings',
            builder: (context, state) => const SettingsScreen(),
          ),
        ],
      ),
    ],
  );
}
