import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/app_provider.dart';
import '../core/app_state.dart';
import '../features/auth/presentation/login_screen.dart';
import '../features/home/presentation/screens/home_screen.dart';import '../features/splash/presentation/splash_screen.dart';

GoRouter createRouter(Ref ref) {
  return GoRouter(
    initialLocation: "/splash",

    redirect: (context, state) {
      final appState = ref.read(appControllerProvider);

      switch (appState.status) {
        case AppStatus.loading:
          return state.matchedLocation == "/splash"
              ? null
              : "/splash";

        case AppStatus.unauthenticated:
          return state.matchedLocation == "/login"
              ? null
              : "/login";

        case AppStatus.authenticated:
          if (state.matchedLocation == "/login" ||
              state.matchedLocation == "/splash") {
            return "/";
          }
          return null;
      }
    },

    routes: [
      GoRoute(
        path: "/splash",
        builder: (_, _) => const SplashScreen(),
      ),
      GoRoute(
        path: "/login",
        builder: (_, _) => const LoginScreen(),
      ),
      GoRoute(
        path: "/",
        builder: (_, _) => const HomeScreen(),
      ),
    ],
  );
}