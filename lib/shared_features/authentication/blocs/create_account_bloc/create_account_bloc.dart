import 'package:bloc/bloc.dart';
import 'package:muta_app/client/api_exceptions.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/shared_features/authentication/blocs/create_account_bloc/create_account_state.dart';
import 'package:muta_app/shared_features/authentication/domain/usecases/register_usecase.dart';
import 'package:muta_app/shared_features/authentication/domain/usecases/sign_in_with_apple_usecase.dart';
import 'package:muta_app/shared_features/authentication/domain/usecases/sign_in_with_google_usecase.dart';
import 'package:muta_app/core/router/router.dart';

import '../../../../user_app/features/home/presentation/route/home_route.dart';

class CreateAccountBloc extends Cubit<CreateAccountState> {
  final RegisterUseCase registerUseCase;
  final SignInWithAppleUseCase signInWithAppleUseCase;
  final SignInWithGoogleUseCase signInWithGoogleUseCase;

  CreateAccountBloc({
    required this.registerUseCase,
    required this.signInWithAppleUseCase,
    required this.signInWithGoogleUseCase,
  }) : super(const CreateAccountState());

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
      await registerUseCase(
        email: email,
        phoneNumber: phoneNumber,
        password: password,
      );
      showSuccessMessage(
        'We have sent you a verification email. Please check your inbox.',
        title: 'Account Created',
      );
      VerifyEmailRoute(
        email: email,
      ).push(AppRouter.router.routerDelegate.navigatorKey.currentContext!);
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
      await signInWithAppleUseCase();
      const HomeRoute().go(
        AppRouter.router.routerDelegate.navigatorKey.currentContext!,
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

  Future<void> registerWithGoogle() async {
    if (state.status == StateStatus.loading) return;
    try {
      emit(
        state.copyWith(
          status: StateStatus.loading,
          method: 'registerWithGoogle',
        ),
      );
      await signInWithGoogleUseCase();
      const HomeRoute().go(
        AppRouter.router.routerDelegate.navigatorKey.currentContext!,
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
}
