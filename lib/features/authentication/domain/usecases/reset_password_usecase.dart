import 'package:muta_app/features/authentication/domain/repositories/auth_repository.dart';

class ResetPasswordUseCase {
  final IAuthRepository repository;

  ResetPasswordUseCase(this.repository);

  Future<void> call({
    required String email,
    required String password,
  }) async {
    return await repository.resetPassword(email: email, password: password);
  }
}
