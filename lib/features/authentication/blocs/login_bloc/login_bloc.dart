import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/client/api_exceptions.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/core/utils/state_status.dart';
import 'package:muta_app/features/authentication/blocs/login_bloc/login_bloc_state.dart';
import 'package:muta_app/features/authentication/model/repository/auth_repository.dart';
import 'package:muta_app/features/authentication/screens/verify_email_screen.dart';
import 'package:muta_app/features/home/presentation/screens/home_screen.dart';
import 'package:muta_app/router.dart';

class LoginBloc extends Cubit<LoginBlocState> {
  final AuthRepository authRepository;
  LoginBloc({required this.authRepository}) : super(LoginBlocState());

  Future<void> loginWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    if (state.status == StateStatus.loading) return;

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
      showSuccessMessage(
        'We have sent you a verification email. Please check your inbox.',
        title: 'Account Created',
      );
      AppRouter.router.goNamed(HomeScreen.name);
    } catch (e) {
      if (e is ApiExceptions) {
        if (e.statusCode == 405) {
          authRepository.sendVerificationEmail(email: email);
          AppRouter.router.pushNamed(
            VerifyEmailScreen.name,
            pathParameters: {'email': email},
          );
        }
        showErrorMessage(e.message);
      } else {
        showErrorMessage(e.toString());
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
    } catch (e) {
      if (e is ApiExceptions) {
        showErrorMessage(e.message);
      } else {
        showErrorMessage(e.toString());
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
    } catch (e) {
      if (e is ApiExceptions) {
        showErrorMessage(e.message);
      } else {
        showErrorMessage(e.toString());
      }
    } finally {
      emit(state.copyWith(status: StateStatus.initial));
    }
  }
}
