import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:muta_app/shared_features/authentication/blocs/create_account_bloc/create_account_bloc.dart';
import 'package:muta_app/shared_features/authentication/blocs/forgot_password_bloc/forgot_password_bloc.dart';
import 'package:muta_app/shared_features/authentication/blocs/login_bloc/login_bloc.dart';
import 'package:muta_app/shared_features/authentication/blocs/reset_password_bloc/reset_password_bloc.dart';
import 'package:muta_app/shared_features/authentication/blocs/verification_bloc/verification_bloc.dart';
import 'package:muta_app/shared_features/authentication/presentation/screens/forgot_password_screen.dart';
import 'package:muta_app/shared_features/authentication/presentation/screens/login_screen.dart';
import 'package:muta_app/shared_features/authentication/presentation/screens/reset_password_screen.dart';
import 'package:muta_app/shared_features/authentication/presentation/screens/sign_up_screen.dart';
import 'package:muta_app/shared_features/authentication/presentation/screens/verify_email_screen.dart';
import 'package:muta_app/shared_features/authentication/presentation/screens/verify_reset_password_screen.dart';
import 'package:muta_app/shared_features/authentication/presentation/screens/welcome_screen.dart';
import 'package:muta_app/locator.dart';

part 'auth_routes.g.dart';

@TypedGoRoute<WelcomeRoute>(path: '/auth/welcome')
class WelcomeRoute extends GoRouteData with $WelcomeRoute {
  const WelcomeRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return WelcomeScreen();
  }
}

@TypedGoRoute<SignUpRoute>(path: '/auth/sign-up')
class SignUpRoute extends GoRouteData with $SignUpRoute {
  const SignUpRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => CreateAccountBloc(
        registerUseCase: sl(),
        signInWithAppleUseCase: sl(),
        signInWithGoogleUseCase: sl(),
      ),
      child: SignUpScreen(),
    );
  }
}

@TypedGoRoute<LoginRoute>(path: '/auth/login')
class LoginRoute extends GoRouteData with $LoginRoute {
  const LoginRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => LoginBloc(
        loginUseCase: sl(),
        signInWithAppleUseCase: sl(),
        signInWithGoogleUseCase: sl(),
      ),
      child: LoginScreen(),
    );
  }
}

@TypedGoRoute<ForgotPasswordRoute>(path: '/auth/forgot-password')
class ForgotPasswordRoute extends GoRouteData with $ForgotPasswordRoute {
  const ForgotPasswordRoute({this.email});

  final String? email;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) {
        return ForgotPasswordBloc(usecase: sl());
      },
      child: ForgotPasswordScreen(email: email ?? ''),
    );
  }
}

@TypedGoRoute<VerifyResetPasswordRoute>(
  path: '/auth/verify-reset-password/:email',
)
class VerifyResetPasswordRoute extends GoRouteData
    with $VerifyResetPasswordRoute {
  const VerifyResetPasswordRoute({required this.email});

  final String email;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => VerificationBloc(
        verifyOtpUseCase: sl(),
        sendVerificationEmailUseCase: sl(),
        sendPasswordResetEmailUseCase: sl(),
        verifyResetPasswordUseCase: sl(),
      ),
      child: VerifyResetPasswordScreen(email: email),
    );
  }
}

@TypedGoRoute<ResetPasswordRoute>(path: '/auth/reset-password/:email')
class ResetPasswordRoute extends GoRouteData with $ResetPasswordRoute {
  const ResetPasswordRoute({required this.email});

  final String email;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => ResetPasswordBloc(resetPasswordUseCase: sl()),
      child: ResetPasswordScreen(email: email),
    );
  }
}

@TypedGoRoute<VerifyEmailRoute>(path: '/auth/verify-email')
class VerifyEmailRoute extends GoRouteData with $VerifyEmailRoute {
  const VerifyEmailRoute({this.email});

  final String? email;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => VerificationBloc(
        verifyOtpUseCase: sl(),
        sendVerificationEmailUseCase: sl(),
        sendPasswordResetEmailUseCase: sl(),
        verifyResetPasswordUseCase: sl(),
      ),
      child: VerifyEmailScreen(email: email ?? ''),
    );
  }
}

List<RouteBase> get authRoutes => $appRoutes;
