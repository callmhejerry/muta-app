import 'package:bloc/bloc.dart';
import 'package:muta_app/client/api_exceptions.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/features/authentication/blocs/create_account_bloc/create_account_state.dart';
import 'package:muta_app/features/authentication/model/repository/auth_repository.dart';
import 'package:muta_app/features/authentication/presentation/screens/verify_email_screen.dart';
import 'package:muta_app/router/router.dart';

import 'package:muta_app/router/user_shell_route.dart';

class CreateAccountBloc extends Cubit<CreateAccountState> {
  final AuthRepository authRepository;
  CreateAccountBloc({required this.authRepository})
    : super(CreateAccountState());

  Future<void> registerWithEmailAndPassword({
    required String email,
    required String password,
    required String phoneNumber,
  }) async {
    if (state.status == StateStatus.loading) return;

    try {
      emit(
        state.copyWith(
          status: StateStatus.loading,
          method: 'registerWithEmailAndPassword',
        ),
      );
      await authRepository.registerWithEmailAndPassword(
        email: email,
        phoneNumber: phoneNumber,
        password: password,
      );
      showSuccessMessage(
        'We have sent you a verification email. Please check your inbox.',
        title: 'Account Created',
      );
      AppRouter.router.pushNamed(
        VerifyEmailScreen.name,
        queryParameters: {'email': email},
      );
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

  Future<void> registerWithApple() async {
    if (state.status == StateStatus.loading) return;
    try {
      emit(
        state.copyWith(
          status: StateStatus.loading,
          method: 'registerWithApple',
        ),
      );
      await authRepository.signInWithApple();
      const HomeRoute().go(AppRouter.router.routerDelegate.navigatorKey.currentContext!);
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

  Future<void> registerWithGoogle() async {
    if (state.status == StateStatus.loading) return;
    try {
      emit(
        state.copyWith(
          status: StateStatus.loading,
          method: 'registerWithGoogle',
        ),
      );
      await authRepository.signInWithGoogle();
      const HomeRoute().go(AppRouter.router.routerDelegate.navigatorKey.currentContext!);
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
