import 'package:muta_app/core/enums/state_status.dart';

class LogWeightAndHeightState {
  final StateStatus status;
  final String? errorMessage;
  final bool isWeightLogged;
  final bool isHeightLogged;

  LogWeightAndHeightState({
    this.status = StateStatus.initial,
    this.errorMessage,
    this.isWeightLogged = false,
    this.isHeightLogged = false,
  });

  LogWeightAndHeightState copyWith({
    StateStatus? status,
    String? errorMessage,
    bool? isWeightLogged,
    bool? isHeightLogged,
  }) {
    return LogWeightAndHeightState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      isWeightLogged: isWeightLogged ?? this.isWeightLogged,
      isHeightLogged: isHeightLogged ?? this.isHeightLogged,
    );
  }
}
