import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/client/api_exceptions.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/shared_features/authentication/blocs/reset_password_bloc/reset_password_bloc_state.dart';
import 'package:muta_app/shared_features/authentication/domain/usecases/reset_password_usecase.dart';

class ResetPasswordBloc extends Cubit<ResetPasswordBlocState> {
  final ResetPasswordUseCase resetPasswordUseCase;
  ResetPasswordBloc({required this.resetPasswordUseCase})
    : super(const ResetPasswordBlocState());

  Future<void> resetPassword({
    required String email,
    required String newPassword,
    VoidCallback? onSuccess,
  }) async {
    if (state.status == StateStatus.loading) return;
    try {
      emit(state.copyWith(status: StateStatus.loading));
      await resetPasswordUseCase(email: email, password: newPassword);
      if (onSuccess != null) {
        onSuccess();
      }
    } catch (e, stackTrace) {
      if (e is AppException) {
        showErrorMessage(e.message, error: e, stackTrace: stackTrace);
      } else {
        showErrorMessage(e.toString(), error: e, stackTrace: stackTrace);
      }
    }
    emit(state.copyWith(status: StateStatus.initial));
  }
}
