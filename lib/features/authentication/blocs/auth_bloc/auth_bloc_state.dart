import 'package:muta_app/core/enums/auth_state.dart';

class AuthBlocState {
  final AuthState authState;
  final String? token;
  AuthBlocState({required this.authState, required this.token});

  AuthBlocState copyWith({AuthState? authState, String? token}) {
    return AuthBlocState(
      authState: authState ?? this.authState,
      token: token ?? this.token,
    );
  }
}
