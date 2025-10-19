import 'package:muta_app/core/enums/state_status.dart';

class ChangePasswordState {
  final StateStatus stateStatus;
  final String? errorMessage;
  final dynamic error;

  ChangePasswordState({
    required this.error,
    required this.errorMessage,
    required this.stateStatus,
  });

  ChangePasswordState copyWith({
    StateStatus? stateStatus,
    String? errorMessage,
    dynamic error,
  }) {
    return ChangePasswordState(
      stateStatus: stateStatus ?? this.stateStatus,
      errorMessage: errorMessage ?? this.errorMessage,
      error: error ?? this.error,
    );
  }
}
