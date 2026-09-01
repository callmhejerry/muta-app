import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/coach_app/home/presentation/routes/coach_home_routes.dart';
import 'package:muta_app/coach_app/routes/coach_app_routes.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/shared_features/authentication/presentation/auth_routes.dart';
import 'package:muta_app/shared_features/onboarding/presentation/onboarding_routes.dart';
import 'package:muta_app/shared_features/onboarding/presentation/screens/splash_screen.dart';

import 'package:muta_app/core/router/redirect.dart';
import 'package:muta_app/core/router/go_router_refresh_stream.dart';
import 'package:muta_app/shared_features/authentication/blocs/auth_bloc/auth_bloc.dart';
import 'package:muta_app/user_app/features/home/presentation/route/home_route.dart';

import 'package:muta_app/user_app/route/user_app_route.dart';

export 'user_shell_route.dart';
export '../../shared_features/authentication/presentation/auth_routes.dart'
    hide $appRoutes;
export '../../shared_features/onboarding/presentation/onboarding_routes.dart'
    hide $appRoutes;

part 'router.g.dart';

abstract class AppRouter {
  static GlobalKey<NavigatorState> rootNavigatorKey =
      GlobalKey<NavigatorState>();

  static late GoRouter router;
  static bool _isInitialized = false;

  static void resetForTest() {
    _isInitialized = false;
  }

  static void setupRouter(AuthBloc authBloc) {
    if (_isInitialized) return;
    _isInitialized = true;
    router = GoRouter(
      navigatorKey: rootNavigatorKey,
      initialLocation: '/splash',
      debugLogDiagnostics: kDebugMode,
      onException: (context, state, router) {
        debugPrint("❌ router exception: ${state.uri.toString()}");

        switch (AppConfig.userType) {
          case UserType.coach:
            router.go(CoachOverviewRoute().location);
            break;
          case UserType.user:
            router.go(HomeRoute().location);

            break;
        }
      },
      refreshListenable: GoRouterRefreshStream(authBloc.stream),
      redirect: (context, state) {
        return redirectLogic(
          currentPath: state.uri.path,
          authBloc: authBloc,
          allowedRoutes: [
            '/auth/welcome',
            '/auth/login',
            '/auth/sign-up',
            '/auth/forgot-password',
            '/auth/verify-reset-password',
            '/auth/reset-password',
            '/auth/verify-email',
            '/getting-started',
            '/getting-things-ready',
            '/onboarding',
            '/profile-image',
          ],
        );
      },
      routes: [
        $splashRoute,
        $coachAppRoute,
        $userAppRoute,

        ...authRoutes,
        ...onboardingRoutes,
      ],
    );
  }
}

@TypedGoRoute<SplashRoute>(path: '/splash')
class SplashRoute extends GoRouteData with $SplashRoute {
  const SplashRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const SplashScreen();
}
