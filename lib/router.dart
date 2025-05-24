import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/features/authentication/blocs/create_account_bloc/create_account_bloc.dart';
import 'package:muta_app/features/authentication/blocs/login_bloc/login_bloc.dart';
import 'package:muta_app/features/authentication/blocs/reset_password_bloc/reset_password_bloc.dart';
import 'package:muta_app/features/authentication/blocs/verification_bloc/verification_bloc.dart';
import 'package:muta_app/features/authentication/screens/forgot_password_screen.dart';
import 'package:muta_app/features/authentication/screens/login_screen.dart';
import 'package:muta_app/features/authentication/screens/reset_password_screen.dart';
import 'package:muta_app/features/authentication/screens/sign_up_screen.dart';
import 'package:muta_app/features/authentication/screens/verify_email_screen.dart';
import 'package:muta_app/features/authentication/screens/verify_reset_password_screen.dart';
import 'package:muta_app/features/authentication/screens/welcome_screen.dart';
import 'package:muta_app/features/home/home_screen.dart';
import 'package:muta_app/features/onboarding/screens/getting_started_screen.dart';
import 'package:muta_app/features/onboarding/screens/getting_things_ready_screen.dart';
import 'package:muta_app/features/onboarding/screens/onboarding_screen.dart';
import 'package:muta_app/features/onboarding/view_model/onboarding_view_model.dart';
import 'package:bloc/bloc.dart';
import 'package:muta_app/locator.dart';

abstract class AppRouter {
  static final router = GoRouter(
    initialLocation: GettingStartedScreen.path,
    debugLogDiagnostics: true,
    redirect: (context, state) {
      final isFirstTimeUser = OnboardingViewModel.isFirstTimeUser;
      if (isFirstTimeUser) {
        return OnboardingScreen.path;
      }
      return null;
    },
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
          return BlocProvider(
            create: (context) => CreateAccountBloc(authRepository: sl()),
            child: SignUpScreen(),
          );
        },
      ),
      GoRoute(
        path: LoginScreen.path,
        name: LoginScreen.name,
        builder: (context, state) {
          return BlocProvider(
            create: (context) => LoginBloc(authRepository: sl()),
            child: LoginScreen(),
          );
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
          return BlocProvider(
            create: (context) => VerificationBloc(authRepository: sl()),
            child: VerifyResetPasswordScreen(email: email ?? ''),
          );
        },
      ),
      GoRoute(
        path: ResetPasswordScreen.path,
        name: ResetPasswordScreen.name,
        builder: (context, state) {
          final email = state.pathParameters['email'];
          return BlocProvider(
            create: (context) => ResetPasswordBloc(authRepository: sl()),
            child: ResetPasswordScreen(email: email!),
          );
        },
      ),
      GoRoute(
        path: VerifyEmailScreen.path,
        name: VerifyEmailScreen.name,
        builder: (context, state) {
          final email = state.pathParameters['email'];
          return BlocProvider(
            create: (context) => VerificationBloc(authRepository: sl()),
            child: VerifyEmailScreen(email: email ?? ''),
          );
        },
      ),

      GoRoute(
        path: GettingThingsReadyScreen.path,
        name: GettingThingsReadyScreen.name,
        builder: (context, state) {
          return GettingThingsReadyScreen();
        },
      ),
      GoRoute(
        path: GettingStartedScreen.path,
        name: GettingStartedScreen.name,
        builder: (context, state) {
          return GettingStartedScreen();
        },
      ),
    ],
  );
}
