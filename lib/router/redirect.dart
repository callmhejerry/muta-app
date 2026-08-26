import 'package:muta_app/core/enums/auth_state.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/features/authentication/blocs/auth_bloc/auth_bloc_state.dart';
import 'package:muta_app/features/authentication/presentation/screens/welcome_screen.dart';
import 'package:muta_app/features/home/presentation/screens/coach_overview_screen.dart';
import 'package:muta_app/features/home/presentation/screens/home_screen.dart';
import 'package:muta_app/features/onboarding/presentation/screens/getting_started_screen.dart';
import 'package:muta_app/features/user_profile/model/repository/user_repository.dart';
import 'package:muta_app/locator.dart';
import 'package:muta_app/features/onboarding/view_model/onboarding_view_model.dart';

String? redirectLogic({
  required String currentPath,
  required AuthBlocState authBlocState,
  required List<String> allowedRoutes,
}) {
  switch (authBlocState.authState) {
    case AuthState.authenticated:
      try {
        final userRepository = sl.get<UserRepository>();
        final user = userRepository.user;

        if (user == null) {
          return WelcomeScreen.path;
        }

        if (!user.isRegistrationComplete) {
          // Only redirect to GettingStartedScreen if not already there
          if (currentPath != GettingStartedScreen.path) {
            return GettingStartedScreen.path;
          }
          return null;
        }

        // If user is authenticated and on a public auth route, redirect to their home
        final isAuthRoute = allowedRoutes.any((route) => route == currentPath);
        if (isAuthRoute) {
          switch (AppConfig.userType) {
            case UserType.coach:
              return CoachOverviewScreen.path;
            case UserType.user:
              return HomeScreen.path;
          }
        }
        return null; // Let them pass
      } catch (e) {
        return WelcomeScreen.path;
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

      return WelcomeScreen.path;

    case AuthState.unknown:
      // Typically show splash screen while loading
      return null;
  }
}
