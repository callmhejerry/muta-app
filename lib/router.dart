import 'package:go_router/go_router.dart';
import 'package:muta_app/presentation/authentication/screens/login_screen.dart';
import 'package:muta_app/presentation/authentication/screens/sign_up_screen.dart';
import 'package:muta_app/presentation/authentication/screens/welcome_screen.dart';
import 'package:muta_app/presentation/home/home_screen.dart';
import 'package:muta_app/presentation/onboarding/screens/onboarding_screen.dart';

abstract class AppRouter {
  static final router = GoRouter(
    initialLocation: OnboardingScreen.path,
    routes: [
      GoRoute(
        path: OnboardingScreen.path,
        name: OnboardingScreen.name,
        builder: (context, state) {
          return OnboardingScreen();
        },
      ),
      GoRoute(
        path: HomeScreen.path,
        name: HomeScreen.name,
        builder: (context, state) {
          return HomeScreen();
        },
      ),

      // Auth Routes
      GoRoute(
        path: WelcomeScreen.path,
        name: WelcomeScreen.name,
        builder: (context, state) {
          return WelcomeScreen();
        },
      ),
      GoRoute(
        path: SignUpScreen.path,
        name: SignUpScreen.name,
        builder: (context, state) {
          return SignUpScreen();
        },
      ),
      GoRoute(
        path: LoginScreen.path,
        name: LoginScreen.name,
        builder: (context, state) {
          return LoginScreen();
        },
      ),
    ],
  );
}
