import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/client/api_exceptions.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/features/authentication/blocs/verification_bloc/verification_state.dart';
import 'package:muta_app/features/authentication/model/repository/auth_repository.dart';
import 'package:muta_app/features/authentication/presentation/screens/reset_password_screen.dart';
import 'package:muta_app/router/router.dart';

class VerificationBloc extends Cubit<VerificationState> {
  final AuthRepository authRepository;
  VerificationBloc({required this.authRepository})
    : super(const VerificationState());

  Future<void> verifyEmail({
    required String email,
    required String otp,
    required String phoneNumberOtp,
    required String phoneNumber,
    VoidCallback? onSuccess,
  }) async {
    if (state.status == StateStatus.loading) return;

    try {
      emit(state.copyWith(status: StateStatus.loading));
      await authRepository.verifyOtp(
        email: email,
        otp: otp,
        phoneNumber: phoneNumber,
        phoneNumberOtp: phoneNumberOtp,
      );
      if (onSuccess != null) {
        onSuccess();
      }
      emit(state.copyWith(status: StateStatus.success));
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

  Future<void> resendVerificationEmail({
    required String email,
    required String phoneNumber,
  }) async {
    try {
      await authRepository.sendVerificationEmail(
        email: email,
        phoneNumber: phoneNumber,
      );
    } catch (_) {}
  }

  Future<void> resendPasswordResetEmail({required String email}) async {
    try {
      await authRepository.sendPasswordResetEmail(email: email);
    } catch (_) {}
  }

  Future<void> verifyPasswordResetEmail({
    required String email,
    required String otp,
    VoidCallback? onSuccess,
  }) async {
    if (state.status == StateStatus.loading) return;

    try {
      emit(state.copyWith(status: StateStatus.loading));
      await authRepository.verifyResetPassword(email: email, otp: otp);
      if (onSuccess != null) {
        onSuccess();
      }
      AppRouter.router.pushNamed(
        ResetPasswordScreen.name,
        pathParameters: {'email': email},
      );
      emit(state.copyWith(status: StateStatus.success));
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
