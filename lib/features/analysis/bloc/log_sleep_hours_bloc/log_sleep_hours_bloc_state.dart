import 'package:muta_app/core/enums/state_status.dart';

class LogSleepHoursBlocState {
  final StateStatus status;
  final String? errorMessage;
  final bool isSuccess;

  LogSleepHoursBlocState({
    this.status = StateStatus.initial,
    this.errorMessage,
    this.isSuccess = false,
  });

  LogSleepHoursBlocState copyWith({
    StateStatus? status,
    String? errorMessage,
    bool? isSuccess,
  }) {
    return LogSleepHoursBlocState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      isSuccess: isSuccess ?? this.isSuccess,
    );
  }
}
