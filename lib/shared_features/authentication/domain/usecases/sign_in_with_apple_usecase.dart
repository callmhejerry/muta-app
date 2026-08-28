import 'package:muta_app/shared_features/authentication/domain/repositories/auth_repository.dart';

class SignInWithAppleUseCase {
  final IAuthRepository repository;

  SignInWithAppleUseCase(this.repository);

  Future<dynamic> call() async {
    return await repository.signInWithApple();
  }
}
