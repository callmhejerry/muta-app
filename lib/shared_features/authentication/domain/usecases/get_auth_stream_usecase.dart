import 'package:muta_app/core/enums/auth_state.dart';
import 'package:muta_app/shared_features/authentication/domain/repositories/auth_repository.dart';

class GetAuthStreamUseCase {
  final IAuthRepository repository;

  GetAuthStreamUseCase(this.repository);

  Stream<(AuthState, String?)> call() {
    return repository.onStateChanged;
  }
}
