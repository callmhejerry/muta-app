import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/client/api_exceptions.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/features/authentication/blocs/login_bloc/login_bloc_state.dart';
import 'package:muta_app/features/authentication/model/repository/auth_repository.dart';
import 'package:muta_app/features/authentication/presentation/screens/verify_email_screen.dart';
import 'package:muta_app/features/home/presentation/screens/home_screen.dart';
import 'package:muta_app/router/router.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

class LoginBloc extends Cubit<LoginBlocState> {
  final AuthRepository authRepository;
  LoginBloc({required this.authRepository}) : super(LoginBlocState());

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
      await authRepository.loginWithEmailAndPassord(
        email: email,
        password: password,
      );
      await transaction.finish(status: const SpanStatus.ok());
      // AppRouter.router.goNamed(HomeScreen.name);
    } catch (e, stackTrace) {
      await transaction.finish(status: const SpanStatus.internalError());
      if (e is AppException) {
        if (e.statusCode == 405) {
          authRepository.sendVerificationEmail(
            email: email,
            phoneNumber: email,
          );
          AppRouter.router.pushNamed(
            VerifyEmailScreen.name,
            queryParameters: {'email': email, 'phoneNumber': email},
          );
        }
        showErrorMessage(e.message, error: e, stackTrace: stackTrace);
      } else {
        showErrorMessage(e.toString(), error: e, stackTrace: stackTrace);
      }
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
      await authRepository.signInWithApple();
      AppRouter.router.goNamed(HomeScreen.name);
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
      await authRepository.signInWithGoogle();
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
