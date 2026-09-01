import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/client/api_exceptions.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/shared_features/authentication/blocs/login_bloc/login_bloc_state.dart';
import 'package:muta_app/shared_features/authentication/domain/usecases/login_usecase.dart';
import 'package:muta_app/shared_features/authentication/domain/usecases/sign_in_with_apple_usecase.dart';
import 'package:muta_app/shared_features/authentication/domain/usecases/sign_in_with_google_usecase.dart';

import 'package:muta_app/core/router/router.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import '../../../../user_app/features/home/presentation/route/home_route.dart';
import '../../../../user_app/route/user_app_route.dart';

class LoginBloc extends Cubit<LoginBlocState> {
  final LoginUseCase loginUseCase;
  final SignInWithAppleUseCase signInWithAppleUseCase;
  final SignInWithGoogleUseCase signInWithGoogleUseCase;

  LoginBloc({
    required this.loginUseCase,
    required this.signInWithAppleUseCase,
    required this.signInWithGoogleUseCase,
  }) : super(const LoginBlocState());

  Future<void> loginWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    if (state.status == StateStatus.loading) return;

    final transaction = Sentry.startTransaction(
      'login',
      'login-with-email-and-password',
    );

    try {
      emit(
        state.copyWith(
          status: StateStatus.loading,
          method: 'registerWithEmailAndPassword',
        ),
      );
      await loginUseCase(email: email, password: password);
      await transaction.finish(status: const SpanStatus.ok());
      // const HomeRoute().go(AppRouter.router.routerDelegate.navigatorKey.currentContext!);
    } catch (e, stackTrace) {
      await transaction.finish(status: const SpanStatus.internalError());

      showErrorMessage(e.toString(), error: e, stackTrace: stackTrace);
    } finally {
      emit(state.copyWith(status: StateStatus.initial));
    }
  }

  Future<void> loginWithApple() async {
    if (state.status == StateStatus.loading) return;
    try {
      emit(
        state.copyWith(
          status: StateStatus.loading,
          method: 'registerWithApple',
        ),
      );
      await signInWithAppleUseCase();
      const HomeRoute().go(userAppNavigatorKey.currentContext!);
    } catch (e, stackTrace) {
      if (e is AppException) {
        showErrorMessage(e.message, error: e, stackTrace: stackTrace);
      } else {
        showErrorMessage(e.toString(), error: e, stackTrace: stackTrace);
      }
    } finally {
      emit(state.copyWith(status: StateStatus.initial));
    }
  }

  Future<void> loginWithGoogle() async {
    if (state.status == StateStatus.loading) return;
    try {
      emit(
        state.copyWith(
          status: StateStatus.loading,
          method: 'registerWithGoogle',
        ),
      );
      await signInWithGoogleUseCase();
    } catch (e, stackTrace) {
      if (e is AppException) {
        showErrorMessage(e.message, error: e, stackTrace: stackTrace);
      } else {
        showErrorMessage(e.toString(), error: e, stackTrace: stackTrace);
      }
    } finally {
      emit(state.copyWith(status: StateStatus.initial));
    }
  }
}
