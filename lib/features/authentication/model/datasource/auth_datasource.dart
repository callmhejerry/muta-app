import 'package:muta_app/client/app_client.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/features/authentication/model/datasource/auth_endpoint.dart';
import 'package:muta_app/features/authentication/model/dto/login_response_dto.dart';

class AuthDatasource {
  final AppClient appClient;
  AuthDatasource({required this.appClient});

  Future<LoginResponseDto> signInWithGoogle({
    required String idToken,
    required String user,
  }) async {
    final data = {'idToken': idToken, 'userType': user};
    final response = await appClient.post(
      path: AuthEndpoint.signInWithGoogle,
      data: data,
    );
    return LoginResponseDto.fromJson(response['data']);
  }

  Future<LoginResponseDto> loginWithEmailAndPassword({
    required String email,
    required String password,
    required UserType userType,
  }) async {
    final data = {
      'email': email,
      'password': password,
      'userType': userType.name,
    };

    final response = await appClient.post(
      path: AuthEndpoint.loginWithEmailAndPassword,
      data: data,
    );
    return LoginResponseDto.fromJson(response['data']);
  }

  Future<dynamic> sendAccountVerificationEmail({
    required String email,
    required String phoneNumber,
  }) async {
    final data = {'email': email, 'phoneNumber': phoneNumber};
    final response = await appClient.post(
      path: AuthEndpoint.sendOtp,
      data: data,
    );
    return response;
  }

  Future<dynamic> registerWithEmailAndPassword({
    required String email,
    required String password,
    required String user,
    required String phoneNumber,
  }) async {
    final data = {
      'email': email,
      'password': password,
      'userType': user,
      'phoneNumber': phoneNumber,
    };
    final response = await appClient.post(
      path: AuthEndpoint.registerWithEmailAndPassword,
      data: data,
    );
    return response;
  }

  Future<dynamic> sendPasswordResetEmail({required String email}) async {
    final data = {'email': email};
    final response = await appClient.post(
      path: AuthEndpoint.sendPasswordResetEmail,
      data: data,
    );
    return response;
  }

  Future<dynamic> resetPassword({
    required String email,
    required String password,
  }) async {
    final data = {'email': email, 'password': password};
    final response = await appClient.post(
      path: AuthEndpoint.resetPassword,
      data: data,
    );
    return response;
  }

  Future<LoginResponseDto> verifyOtp({
    required String email,
    required String phoneNumber,
    required String otp,
    required String phoneNumberOtp,
  }) async {
    final data = {
      'email': email,
      'otp': otp,
      'otpPhoneNumber': phoneNumberOtp,
      'phoneNumber': phoneNumber,
    };
    final response = await appClient.post(
      path: AuthEndpoint.verifyOtp,
      data: data,
    );
    return LoginResponseDto.fromJson(response['data']);
  }

  Future<dynamic> verifyPasswordOtp({
    required String email,
    required String otp,
  }) async {
    final data = {'email': email, 'otp': otp};
    final response = await appClient.post(
      path: AuthEndpoint.verifyPasswordOtp,
      data: data,
    );
    return response;
  }

  Future<dynamic> logout() async {}
}
