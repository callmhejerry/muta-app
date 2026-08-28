import 'package:muta_app/shared_features/authentication/domain/repositories/auth_repository.dart';

class SendVerificationEmailUseCase {
  final IAuthRepository repository;

  SendVerificationEmailUseCase(this.repository);

  Future<void> call({required String email}) async {
    return await repository.sendVerificationEmail(email: email);
  }
}
