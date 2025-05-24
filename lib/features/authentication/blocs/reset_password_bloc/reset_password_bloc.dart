import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/client/api_exceptions.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/core/utils/state_status.dart';
import 'package:muta_app/features/authentication/blocs/reset_password_bloc/reset_password_bloc_state.dart';
import 'package:muta_app/features/authentication/model/repository/auth_repository.dart';

class ResetPasswordBloc extends Cubit<ResetPasswordBlocState> {
  final AuthRepository authRepository;
  ResetPasswordBloc({required this.authRepository})
    : super(ResetPasswordBlocState());

  Future<void> resetPassword({
    required String email,
    required String newPassword,
    VoidCallback? onSuccess,
  }) async {
    if (state.status == StateStatus.loading) return;
    try {
      emit(state.copyWith(status: StateStatus.loading));
      await authRepository.resetPassword(email: email, password: newPassword);
      if (onSuccess != null) {
        onSuccess();
      }
    } catch (e) {
      if (e is ApiExceptions) {
        showErrorMessage(e.message);
      } else {
        showErrorMessage(e.toString());
      }
    }
    emit(state.copyWith(status: StateStatus.initial));
  }
}
