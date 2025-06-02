import 'package:muta_app/core/enums/state_status.dart';

class LoginBlocState {
  final StateStatus status;
  final String? errorMessage;
  final String? method;

  const LoginBlocState({
    this.status = StateStatus.initial,
    this.errorMessage,
    this.method,
  });

  LoginBlocState copyWith({
    StateStatus? status,
    String? errorMessage,
    String? method,
  }) {
    return LoginBlocState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      method: method ?? this.method,
    );
  }
}
