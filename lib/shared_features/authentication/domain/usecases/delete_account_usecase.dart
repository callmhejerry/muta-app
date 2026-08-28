import 'package:muta_app/shared_features/authentication/domain/repositories/auth_repository.dart';

class DeleteAccountUseCase {
  final IAuthRepository repository;

  DeleteAccountUseCase(this.repository);

  Future<void> call() async {
    return repository.deleteAccount();
  }
}
