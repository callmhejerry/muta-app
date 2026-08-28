import 'package:muta_app/core/enums/auth_state.dart';

abstract class IAuthRepository {
  Stream<(AuthState, String?)> get onStateChanged;

  Future<String?> loadAuthKey();
  Future<String?> loadRefreshKey();
  Future<void> setAuthKey(String authKey);
  
  Future<String?> getUser();

  Future<dynamic> signInWithApple();
  Future<dynamic> signInWithGoogle();
  
  Future<void> loginWithEmailAndPassword({
    required String email,
    required String password,
  });

  Future<void> registerWithEmailAndPassword({
    required String email,
    required String password,
    required String phoneNumber,
  });

  Future<void> verifyOtp({
    required String email,
    required String otp,
  });

  Future<void> sendPasswordResetEmail({required String email});

  Future<void> resetPassword({
    required String email,
    required String password,
  });

  Future<void> verifyResetPassword({
    required String email,
    required String otp,
  });

  Future<void> sendVerificationEmail({required String email});

  Future<void> logout();

  Future<void> deleteAccount();
}
