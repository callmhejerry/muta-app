import 'package:flutter/material.dart';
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
import 'package:muta_app/features/diet/presentation/screens/diet_screen.dart';
import 'package:muta_app/features/forum/presentation/screens/forum_screen.dart';
import 'package:muta_app/features/home/app_shell.dart';
import 'package:muta_app/features/home/presentation/screens/daily_challenge_screen.dart';
import 'package:muta_app/features/home/presentation/screens/home_screen.dart';
import 'package:muta_app/features/home/presentation/screens/weekly_challenge_screen.dart';
import 'package:muta_app/features/home/presentation/screens/workout_plan_screen.dart';
import 'package:muta_app/features/notification/screen/notification_screen.dart';
import 'package:muta_app/features/onboarding/blocs/onboarding_bloc.dart';
import 'package:muta_app/features/onboarding/screens/getting_started_screen.dart';
import 'package:muta_app/features/onboarding/screens/getting_things_ready_screen.dart';
import 'package:muta_app/features/onboarding/screens/onboarding_screen.dart';
import 'package:muta_app/features/onboarding/view_model/onboarding_view_model.dart';
import 'package:muta_app/locator.dart';

abstract class AppRouter {
  static GlobalKey<NavigatorState> rootNavigatorKey =
      GlobalKey<NavigatorState>();

  static final router = GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: HomeScreen.path,
    debugLogDiagnostics: true,
    redirect: (context, state) {
      final isFirstTimeUser = OnboardingViewModel.isFirstTimeUser;
      if (isFirstTimeUser) {
        return OnboardingScreen.path;
      }
      return null;
    },
    routes: [
      StatefulShellRoute.indexedStack(
        parentNavigatorKey: rootNavigatorKey,
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                redirect: (context, state) {
                  return null;

                  // return null;

                  // return GettingStartedScreen.path;
                },
                path: HomeScreen.path,
                name: HomeScreen.name,
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                redirect: (context, state) {
                  return null;
                },
                path: DietScreen.path,
                name: DietScreen.name,
                builder: (context, state) => const DietScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                redirect: (context, state) {
                  return null;
                },
                path: ForumScreen.path,
                name: ForumScreen.name,
                builder: (context, state) => const ForumScreen(),
              ),
            ],
          ),
        ],
        builder: (context, state, navigationShell) {
          return AppShell(navigationShell: navigationShell);
        },
      ),
      GoRoute(
        path: WorkoutPlanScreen.path,
        name: WorkoutPlanScreen.name,
        builder: (context, state) {
          return WorkoutPlanScreen();
        },
      ),

      GoRoute(
        path: DailyChallengeScreen.path,
        name: DailyChallengeScreen.name,
        builder: (context, state) => DailyChallengeScreen(),
      ),
      GoRoute(
        path: WeeklyChallengeScreen.path,
        name: WeeklyChallengeScreen.name,
        builder: (context, state) => WeeklyChallengeScreen(),
      ),

      GoRoute(
        path: NotificationScreen.path,
        name: NotificationScreen.name,
        builder: (context, state) {
          return const NotificationScreen();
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

      // Onboarding Routes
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
          return BlocProvider(
            create: (context) => OnboardingBloc(),
            child: GettingStartedScreen(),
          );
        },
      ),
      GoRoute(
        path: OnboardingScreen.path,
        name: OnboardingScreen.name,
        builder: (context, state) {
          return OnboardingScreen();
        },
      ),
    ],
  );
}
