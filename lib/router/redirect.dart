import 'package:muta_app/core/enums/auth_state.dart';
import 'package:muta_app/router/router.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/shared_features/authentication/blocs/auth_bloc/auth_bloc_state.dart';
import 'package:muta_app/user_app/features/user_profile/domain/repositories/user_repository.dart';
import 'package:muta_app/locator.dart';
import 'package:muta_app/shared_features/onboarding/view_model/onboarding_view_model.dart';

import '../coach_app/home/presentation/routes/coach_home_routes.dart';
import '../user_app/features/home/presentation/route/home_route.dart';

String? redirectLogic({
  required String currentPath,
  required AuthBlocState authBlocState,
  required List<String> allowedRoutes,
}) {
  switch (authBlocState.authState) {
    case AuthState.authenticated:
      try {
        final userRepository = sl.get<IUserRepository>();
        final user = userRepository.user;

        if (user == null) {
          return const WelcomeRoute().location;
        }

        if (!user.isRegistrationComplete) {
          // Only redirect to GettingStartedScreen if not already there
          if (currentPath != const GettingStartedRoute().location) {
            return const GettingStartedRoute().location;
          }
          return null;
        }

        // If user is authenticated and on a public auth route or splash, redirect to their home
        final isAuthRoute = allowedRoutes.any((route) => route == currentPath);
        if (isAuthRoute || currentPath == '/splash') {
          switch (AppConfig.userType) {
            case UserType.coach:
              return const CoachOverviewRoute().location;
            case UserType.user:
              return const HomeRoute().location;
          }
        }
        return null; // Let them pass
      } catch (e) {
        return const WelcomeRoute().location;
      }

    case AuthState.unauthenticated:
      final isFirstTimeUser = OnboardingViewModel.isFirstTimeUser;

      // Check if the current route is allowed for unauthenticated users
      final isAllowedRoute = allowedRoutes.any((route) {
        // handle routes with parameters if needed, for now exact match or startswith
        return currentPath.startsWith(route);
      });

      if (isAllowedRoute) return null; // Let them pass to login/signup/etc

      if (isFirstTimeUser) {
        // return OnboardingScreen.path when typed routes are fully set up
        return '/onboarding';
      }

      return const WelcomeRoute().location;

    case AuthState.unknown:
      // Typically show splash screen while loading
      return currentPath == '/splash' ? null : '/splash';
  }
}
