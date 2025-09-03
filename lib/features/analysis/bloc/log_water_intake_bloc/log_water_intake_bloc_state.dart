import 'package:muta_app/core/enums/state_status.dart';

class LogWaterIntakeBlocState {
  final StateStatus status;
  final String? errorMessage;
  final bool isSuccess;

  LogWaterIntakeBlocState({
    this.status = StateStatus.initial,
    this.errorMessage,
    this.isSuccess = false,
  });

  LogWaterIntakeBlocState copyWith({
    StateStatus? status,
    String? errorMessage,
    bool? isSuccess,
  }) {
    return LogWaterIntakeBlocState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      isSuccess: isSuccess ?? this.isSuccess,
    );
  }
}
