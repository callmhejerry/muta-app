import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:muta_app/core/utils/show_toast.dart';

import '../../../../client/api_exceptions.dart';
import '../../../../core/enums/state_status.dart';
import '../../domain/usecases/send_password_reset_email_usecase.dart';

part 'forgot_password_bloc.freezed.dart';

@freezed
abstract class ForgotPasswordBlocState with _$ForgotPasswordBlocState {
  const factory ForgotPasswordBlocState({
    @Default(StateStatus.initial) StateStatus status,
    String? errorMessage,
  }) = _ForgotPasswordBlocState;
}

class ForgotPasswordBloc extends Cubit<ForgotPasswordBlocState> {
  final SendPasswordResetEmailUseCase usecase;
  ForgotPasswordBloc({required this.usecase})
    : super(ForgotPasswordBlocState());

  Future<void> sendPasswordResetEmail({required String email}) async {
    if (state.status == .loading) return;

    try {
      emit(state.copyWith(status: .loading));
      await usecase(email: email);
      emit(state.copyWith(status: .success));
    } catch (e) {
      if (e is AppException) {
        showErrorMessage(e.message, error: e, stackTrace: null);
      } else {
        showErrorMessage(e.toString(), error: e, stackTrace: null);
      }
    }
  }
}
