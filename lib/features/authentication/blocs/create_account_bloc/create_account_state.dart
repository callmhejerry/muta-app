import 'package:muta_app/core/utils/state_status.dart';

class CreateAccountState {
  final StateStatus status;
  final String? errorMessage;
  final String? method;

  const CreateAccountState({
    this.status = StateStatus.initial,
    this.errorMessage,
    this.method,
  });

  CreateAccountState copyWith({
    StateStatus? status,
    String? errorMessage,
    String? method,
  }) {
    return CreateAccountState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      method: method ?? this.method,
    );
  }
}
