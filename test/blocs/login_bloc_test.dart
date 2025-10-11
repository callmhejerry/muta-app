import 'package:bloc_test/bloc_test.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/features/authentication/blocs/login_bloc/login_bloc.dart';
import 'package:muta_app/features/authentication/blocs/login_bloc/login_bloc_state.dart';

void main() {
  blocTest<LoginBloc, LoginBlocState>(
    'emits [MyState] when MyEvent is added.',
    build: () => LoginBloc(authRepository: ),
    act: (bloc) => bloc.loginWithEmailAndPassword(email: "chinedujeremiah2002@gmail.com", password: "Chinedu"),
    expect: () => const LoginBlocState(
      status: StateStatus.loading,
      method: "registerWithEmailAndPassword"
    ),
  );
}
