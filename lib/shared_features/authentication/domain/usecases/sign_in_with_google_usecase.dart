import 'package:muta_app/shared_features/authentication/domain/repositories/auth_repository.dart';

class SignInWithGoogleUseCase {
  final IAuthRepository repository;

  SignInWithGoogleUseCase(this.repository);

  Future<dynamic> call() async {
    return await repository.signInWithGoogle();
  }
}
