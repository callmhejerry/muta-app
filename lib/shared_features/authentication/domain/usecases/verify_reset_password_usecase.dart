import 'package:muta_app/shared_features/authentication/domain/repositories/auth_repository.dart';

class VerifyResetPasswordUseCase {
  final IAuthRepository repository;

  VerifyResetPasswordUseCase(this.repository);

  Future<void> call({required String email, required String otp}) async {
    return await repository.verifyResetPassword(email: email, otp: otp);
  }
}
