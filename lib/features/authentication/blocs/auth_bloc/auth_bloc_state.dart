enum AuthState { unknown, authenticated, unauthenticated }

class AuthBlocState {
  final AuthState authState;
  AuthBlocState({required this.authState});

  AuthBlocState copyWith({AuthState? authState}) {
    return AuthBlocState(authState: authState ?? this.authState);
  }
}
