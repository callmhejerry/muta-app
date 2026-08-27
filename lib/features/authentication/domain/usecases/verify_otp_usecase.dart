import 'package:muta_app/features/authentication/domain/repositories/auth_repository.dart';

class VerifyOtpUseCase {
  final IAuthRepository repository;

  VerifyOtpUseCase(this.repository);

  Future<void> call({
    required String email,
    required String otp,
  }) async {
    return await repository.verifyOtp(
      email: email,
      otp: otp,
    );
  }
}
