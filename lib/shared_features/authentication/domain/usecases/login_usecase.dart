import 'package:muta_app/shared_features/authentication/domain/repositories/auth_repository.dart';

class LoginUseCase {
  final IAuthRepository repository;

  LoginUseCase(this.repository);

  Future<void> call({required String email, required String password}) async {
    return await repository.loginWithEmailAndPassword(
      email: email,
      password: password,
    );
  }
}
