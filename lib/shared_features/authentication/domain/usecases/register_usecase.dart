import 'package:muta_app/shared_features/authentication/domain/repositories/auth_repository.dart';

class RegisterUseCase {
  final IAuthRepository repository;

  RegisterUseCase(this.repository);

  Future<void> call({
    required String email,
    required String password,
    required String phoneNumber,
  }) async {
    return await repository.registerWithEmailAndPassword(
      email: email,
      password: password,
      phoneNumber: phoneNumber,
    );
  }
}
