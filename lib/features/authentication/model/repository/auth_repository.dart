import 'dart:async';

import 'package:google_sign_in/google_sign_in.dart';
import 'package:logger/web.dart';
import 'package:muta_app/client/api_exceptions.dart';
import 'package:muta_app/client/web_socket_client.dart';
import 'package:muta_app/core/enums/auth_state.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/core/utils/auth_key_manager.dart';
import 'package:muta_app/features/authentication/model/datasource/auth_datasource.dart';
import 'package:muta_app/features/user_profile/entites/user_entity.dart';
import 'package:muta_app/features/user_profile/model/repository/user_repository.dart';
import 'package:muta_app/locator.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

class AuthRepository {
  final GoogleSignIn googleSignIn = GoogleSignIn(
    scopes: ['email'],
    clientId:
        "559789789701-gs2rmvbflrr810uaguquesedtvv311al.apps.googleusercontent.com",
    serverClientId:
        '559789789701-pktj8s8k99s02ivn27vallfaqld0qslu.apps.googleusercontent.com',
  );
  final SignInWithApple appleSignIn = SignInWithApple();
  final AuthDatasource authDatasource;
  final AuthKeyManager authKeyManager;
  final UserRepository userRepository;

  AuthRepository({
    required this.authDatasource,
    required this.authKeyManager,
    required this.userRepository,
  });

  Future<String?> loadAuthKey() async {
    return await authKeyManager.loadAuthKey();
  }

  Future<String?> loadRefreshKey() async {
    return await authKeyManager.loadAuthKey();
  }

  Future<void> setAuthKey(String authKey) async {
    return await authKeyManager.setAuthKey(authKey);
  }

  final StreamController<(AuthState, String?)> _authStateController =
      StreamController.broadcast();

  Stream<(AuthState, String?)> get onStateChanged =>
      _authStateController.stream;

  final Logger _log = Logger();

  Future<String?> getUser() async {
    try {
      final authToken = await authKeyManager.loadAuthKey();
      await userRepository.getAccount();
      if (authToken == null) {
        _authStateController.add((AuthState.unauthenticated, null));
      } else {
        _authStateController.add((AuthState.authenticated, authToken));
      }
      return authToken;
    } catch (e) {
      _authStateController.add((AuthState.unauthenticated, null));
      return null;
    }
  }

  Future<dynamic> signInWithApple() async {
    final credentials = await SignInWithApple.getAppleIDCredential(
      scopes: [AppleIDAuthorizationScopes.email],
    );
    _log.i("Authorization Code ${credentials.authorizationCode}");
    _log.i("idToken ${credentials.identityToken}");
    _log.i("User Identifier ${credentials.userIdentifier}");
  }

  Future<dynamic> signInWithGoogle() async {
    final googleAccount = await googleSignIn.signIn();
    if (googleAccount != null) {
      final authentication = await googleAccount.authentication;
      _log.i('idToken: ${authentication.idToken}');
      _log.i('accessToken: ${authentication.accessToken}');
      if (authentication.idToken != null) {
        final response = await authDatasource.signInWithGoogle(
          idToken: authentication.idToken!,
          user: AppConfig.userType.name,
        );

        final token = response.token;

        await authKeyManager.setAuthKey(token);

        final user = response.user.toUserEntity();
        user.signInMethod = SignInMethod.google;
        await userRepository.saveUser(user);

        _authStateController.add((AuthState.authenticated, token));
        return response;
      } else {
        throw UnknownException("Couldn't get credentials from google");
      }
    }
  }

  // Future<dynamic> registerWithGoogle() async {
  //   final googleAccount = await googleSignIn.signIn();
  //   if (googleAccount != null) {
  //     final authentication = await googleAccount.authentication;
  //     _log.i('idToken: ${authentication.idToken}');
  //     _log.i('accessToken: ${authentication.accessToken}');
  //     if (authentication.idToken != null) {
  //       final response = await authDatasource.signInWithGoogle(
  //         idToken: authentication.idToken!,
  //       );
  //       return response;
  //     } else {
  //       throw UnknownException("Couldn't get credentials from google");
  //     }
  //   }
  // }

  // Future<dynamic> registerWithApple() async {
  //   final credentials = await SignInWithApple.getAppleIDCredential(
  //     scopes: [AppleIDAuthorizationScopes.email],
  //   );
  //   _log.i("Authorization Code ${credentials.authorizationCode}");
  //   _log.i("idToken ${credentials.identityToken}");
  //   _log.i("User Identifier ${credentials.userIdentifier}");
  // }

  Future<dynamic> loginWithEmailAndPassord({
    required String email,
    required String password,
  }) async {
    final response = await authDatasource.loginWithEmailAndPassword(
      email: email,
      password: password,
      userType: AppConfig.userType,
    );
    final token = response.token;

    await authKeyManager.setAuthKey(token);
    await userRepository.saveUser(response.user.toUserEntity());
    _authStateController.add((AuthState.authenticated, token));
  }

  Future<dynamic> registerWithEmailAndPassword({
    required String email,
    required String password,
    required String phoneNumber,
  }) async {
    await authDatasource.registerWithEmailAndPassword(
      email: email,
      password: password,
      user: AppConfig.userType.name,
      phoneNumber: phoneNumber,
    );
  }

  Future<dynamic> verifyOtp({
    required String email,
    required String otp,
    required String phoneNumberOtp,
    required String phoneNumber,
  }) async {
    final response = await authDatasource.verifyOtp(
      email: email,
      otp: otp,
      phoneNumber: phoneNumber,
      phoneNumberOtp: phoneNumberOtp,
    );
    final token = response.token;
    await authKeyManager.setAuthKey(token);
    await userRepository.saveUser(response.user.toUserEntity());
    _authStateController.add((AuthState.authenticated, token));
  }

  Future<dynamic> sendPasswordResetEmail({required String email}) async {
    await authDatasource.sendPasswordResetEmail(email: email);
  }

  Future<dynamic> resetPassword({
    required String email,
    required String password,
  }) async {
    await authDatasource.resetPassword(email: email, password: password);
  }

  Future<dynamic> verifyResetPassword({
    required String email,
    required String otp,
  }) async {
    await authDatasource.verifyPasswordOtp(email: email, otp: otp);
  }

  Future<dynamic> sendVerificationEmail({
    required String email,
    required String phoneNumber,
  }) async {
    await authDatasource.sendAccountVerificationEmail(
      email: email,
      phoneNumber: phoneNumber,
    );
  }

  Future<void> logout() async {
    try {
      // await authDatasource.logout();
      await authKeyManager.clearAuthKey();
      await googleSignIn.signOut();
      _authStateController.add((AuthState.unauthenticated, null));
      sl<WebSocketClient>().disconnect();
    } catch (e) {
      _log.e("Logout failed: $e");
    }
  }

  Future<void> deleteAccount() async {
    try {
      await userRepository.deleteAccount();
      await authKeyManager.clearAuthKey();
      await googleSignIn.signOut();
      _authStateController.add((AuthState.unauthenticated, null));
      sl<WebSocketClient>().disconnect();
    } catch (e) {
      _log.e("Logout failed: $e");
    }
  }
}
