import 'package:muta_app/core/utils/state_status.dart';

class ResetPasswordBlocState {
  final StateStatus status;
  final String? errorMessage;

  ResetPasswordBlocState({
    this.status = StateStatus.initial,
    this.errorMessage,
  });

  ResetPasswordBlocState copyWith({StateStatus? status, String? errorMessage}) {
    return ResetPasswordBlocState(
      errorMessage: errorMessage ?? this.errorMessage,
      status: status ?? this.status,
    );
  }
}
