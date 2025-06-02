import 'package:muta_app/core/enums/state_status.dart';

class VerificationState {
  final StateStatus status;
  final String? errorMessage;

  const VerificationState({
    this.status = StateStatus.initial,
    this.errorMessage,
  });
  VerificationState copyWith({StateStatus? status, String? errorMessage}) {
    return VerificationState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
