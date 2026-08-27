import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:muta_app/core/enums/auth_state.dart';
import 'package:muta_app/features/authentication/blocs/auth_bloc/auth_bloc.dart';
import 'package:muta_app/features/authentication/blocs/auth_bloc/auth_bloc_state.dart';
import 'package:muta_app/features/authentication/domain/usecases/get_auth_stream_usecase.dart';
import 'package:muta_app/features/authentication/domain/usecases/get_user_auth_usecase.dart';
import 'package:muta_app/features/authentication/domain/usecases/logout_usecase.dart';

class MockGetAuthStreamUseCase extends Mock implements GetAuthStreamUseCase {}
class MockGetUserAuthUseCase extends Mock implements GetUserAuthUseCase {}
class MockLogoutUseCase extends Mock implements LogoutUseCase {}

void main() {
  late MockGetAuthStreamUseCase getAuthStreamUseCase;
  late MockGetUserAuthUseCase getUserAuthUseCase;
  late MockLogoutUseCase logoutUseCase;

  setUp(() {
    getAuthStreamUseCase = MockGetAuthStreamUseCase();
    getUserAuthUseCase = MockGetUserAuthUseCase();
    logoutUseCase = MockLogoutUseCase();
  });

  blocTest<AuthBloc, AuthBlocState>(
    'emits nothing initially when stream is empty',
    build: () {
      when(() => getAuthStreamUseCase()).thenAnswer((_) => const Stream.empty());
      return AuthBloc(
        getAuthStreamUseCase: getAuthStreamUseCase,
        getUserAuthUseCase: getUserAuthUseCase,
        logoutUseCase: logoutUseCase,
      );
    },
    expect: () => [],
  );
}
