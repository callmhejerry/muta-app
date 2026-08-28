import 'package:muta_app/shared_features/authentication/domain/repositories/auth_repository.dart';

class GetUserAuthUseCase {
  final IAuthRepository repository;

  GetUserAuthUseCase(this.repository);

  Future<String?> call() async {
    return await repository.getUser();
  }
}
