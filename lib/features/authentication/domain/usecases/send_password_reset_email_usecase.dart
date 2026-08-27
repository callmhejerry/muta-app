import 'package:muta_app/features/authentication/domain/repositories/auth_repository.dart';

class SendPasswordResetEmailUseCase {
  final IAuthRepository repository;

  SendPasswordResetEmailUseCase(this.repository);

  Future<void> call({required String email}) async {
    return await repository.sendPasswordResetEmail(email: email);
  }
}
