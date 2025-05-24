abstract class AuthEndpoint {
  static const String registerWithEmailAndPassword = '/auth/register';
  static const String loginWithEmailAndPassword = '/auth/login';
  static const String sendPasswordResetEmail = '/auth/forgot-password';
  static const String resetPassword = '/auth/reset-password';
  static const String sendOtp = '/auth/send-otp';
  static const String verifyOtp = '/auth/verify-otp';
  static const String verifyPasswordOtp = '/auth/verify-password-otp';
  static const String refreshToken = '/auth/refresh-token';
  static const String signInWithGoogle = '/auth/google-signup';
}
