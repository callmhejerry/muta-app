import 'package:muta_app/core/enums/auth_state.dart';
import 'package:muta_app/core/router/router.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/shared_features/authentication/blocs/auth_bloc/auth_bloc.dart';
import 'package:muta_app/user_app/features/subscription/presentation/routes/subscription_route.dart';
import 'package:muta_app/user_app/features/user_profile/domain/repositories/user_repository.dart';
import 'package:muta_app/locator.dart';
import 'package:muta_app/shared_features/onboarding/view_model/onboarding_view_model.dart';

import '../../coach_app/home/presentation/routes/coach_home_routes.dart';
import '../../user_app/features/home/presentation/route/home_route.dart';

String? redirectLogic({
  required String currentPath,
  required AuthBloc authBloc,
  required List<String> allowedRoutes,
}) {
  switch (authBloc.state.authState) {
    case AuthState.authenticated:
      try {
        final userRepository = sl.get<IUserRepository>();
        final user = userRepository.user;

        if (user == null) {
          return const WelcomeRoute().location;
        }

        // 1. Incomplete registration → force Getting Started
        if (!user.isRegistrationComplete) {
          if (currentPath != const GettingStartedRoute().location) {
            return const GettingStartedRoute().location;
          }
          return null;
        }

        // 2. Check deep link as early as possible (only for non-coaches)
        final deepLinkRedirect = getRedirectRoute(authBloc: authBloc);
        if (deepLinkRedirect != null) {
          return deepLinkRedirect;
        }

        // 3. If on public auth route or splash → go to home
        final isAuthRoute = allowedRoutes.any((route) => route == currentPath);

        if (isAuthRoute || currentPath == '/splash') {
          switch (AppConfig.userType) {
            case UserType.coach:
              return const CoachOverviewRoute().location;
            case UserType.user:
              return const HomeRoute().location;
          }
        }

        // 4. Otherwise stay where they are
        return null;
      } catch (e) {
        return const WelcomeRoute().location;
      }

    case AuthState.unauthenticated:
      final isFirstTimeUser = OnboardingViewModel.isFirstTimeUser;

      final isAllowedRoute = allowedRoutes.any((route) {
        return currentPath.startsWith(route);
      });

      if (isAllowedRoute) return null;

      if (isFirstTimeUser) {
        return '/onboarding';
      }

      return const WelcomeRoute().location;

    case AuthState.unknown:
      return currentPath == '/splash' ? null : '/splash';
  }
}

String? getRedirectRoute({required AuthBloc authBloc}) {
  // Coaches should never be sent to the redeem-gift flow
  if (AppConfig.userType == UserType.coach) {
    // Optional: clear the deep link so it doesn't linger
    if (authBloc.state.deepLink != null &&
        !authBloc.state.hasProcessedDeepLink) {
      authBloc.markDeepLinkProcessed();
    }
    return null;
  }

  if (authBloc.state.deepLink == null || authBloc.state.hasProcessedDeepLink) {
    return null;
  }

  final uri = Uri.tryParse(authBloc.state.deepLink!);
  if (uri == null) return null;

  final path = uri.path;
  final query = uri.queryParameters;

  if (query.containsKey("code") &&
      query.containsKey("gifter") &&
      path.contains("redeem-gift")) {
    authBloc.markDeepLinkProcessed();

    return RedeemSubscriptionRoute(
      code: query["code"]!,
      gifter: query["gifter"]!,
    ).location;
  }

  return null;
}
