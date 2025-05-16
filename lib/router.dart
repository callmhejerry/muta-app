import 'package:go_router/go_router.dart';
import 'package:muta_app/presentation/authentication/screens/forgot_password_screen.dart';
import 'package:muta_app/presentation/authentication/screens/login_screen.dart';
import 'package:muta_app/presentation/authentication/screens/reset_password_screen.dart';
import 'package:muta_app/presentation/authentication/screens/sign_up_screen.dart';
import 'package:muta_app/presentation/authentication/screens/verify_reset_password_screen.dart';
import 'package:muta_app/presentation/authentication/screens/welcome_screen.dart';
import 'package:muta_app/presentation/home/home_screen.dart';
import 'package:muta_app/presentation/onboarding/screens/onboarding_screen.dart';

abstract class AppRouter {
  static final router = GoRouter(
    initialLocation: OnboardingScreen.path,
    debugLogDiagnostics: true,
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
      GoRoute(
        path: ForgotPasswordScreen.path,
        name: ForgotPasswordScreen.name,
        builder: (context, state) {
          final email = state.uri.queryParameters['email'];
          return ForgotPasswordScreen(email: email ?? '');
        },
      ),
      GoRoute(
        path: VerifyResetPasswordScreen.path,
        name: VerifyResetPasswordScreen.name,
        builder: (context, state) {
          final email = state.pathParameters['email'];
          return VerifyResetPasswordScreen(email: email ?? '');
        },
      ),
      GoRoute(
        path: ResetPasswordScreen.path,
        name: ResetPasswordScreen.name,
        builder: (context, state) {
          return ResetPasswordScreen();
        },
      ),
    ],
  );
}
