import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/client/api_exceptions.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/shared_features/authentication/blocs/verification_bloc/verification_state.dart';
import 'package:muta_app/shared_features/authentication/domain/usecases/send_password_reset_email_usecase.dart';
import 'package:muta_app/shared_features/authentication/domain/usecases/send_verification_email_usecase.dart';
import 'package:muta_app/shared_features/authentication/domain/usecases/verify_otp_usecase.dart';
import 'package:muta_app/shared_features/authentication/domain/usecases/verify_reset_password_usecase.dart';
import 'package:muta_app/core/router/router.dart';

class VerificationBloc extends Cubit<VerificationState> {
  final VerifyOtpUseCase verifyOtpUseCase;
  final SendVerificationEmailUseCase sendVerificationEmailUseCase;
  final SendPasswordResetEmailUseCase sendPasswordResetEmailUseCase;
  final VerifyResetPasswordUseCase verifyResetPasswordUseCase;

  VerificationBloc({
    required this.verifyOtpUseCase,
    required this.sendVerificationEmailUseCase,
    required this.sendPasswordResetEmailUseCase,
    required this.verifyResetPasswordUseCase,
  }) : super(const VerificationState());

  Future<void> verifyEmail({
    required String email,
    required String otp,
    VoidCallback? onSuccess,
  }) async {
    if (state.status == StateStatus.loading) return;

    try {
      emit(state.copyWith(status: StateStatus.loading));
      await verifyOtpUseCase(email: email, otp: otp);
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

  Future<void> resendVerificationEmail({required String email}) async {
    try {
      await sendVerificationEmailUseCase(email: email);
    } catch (_) {}
  }

  Future<void> resendPasswordResetEmail({required String email}) async {
    try {
      await sendPasswordResetEmailUseCase(email: email);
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
      await verifyResetPasswordUseCase(email: email, otp: otp);
      if (onSuccess != null) {
        onSuccess();
      }
      ResetPasswordRoute(
        email: email,
      ).push(AppRouter.router.routerDelegate.navigatorKey.currentContext!);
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
