import 'package:muta_app/core/enums/auth_state.dart';

class AuthBlocState {
  final AuthState authState;
  AuthBlocState({required this.authState});

  AuthBlocState copyWith({AuthState? authState}) {
    return AuthBlocState(authState: authState ?? this.authState);
  }
}
