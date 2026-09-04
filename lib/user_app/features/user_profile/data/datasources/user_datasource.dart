import 'package:dio/dio.dart';
import 'package:muta_app/client/app_client.dart';
import 'package:muta_app/core/enums/fitness_level.dart';
import 'package:muta_app/core/utils/convert_feet_inches_to_feet.dart';
import 'package:muta_app/user_app/features/user_profile/data/datasources/user_endpoint.dart';
import 'package:muta_app/user_app/features/user_profile/data/models/log_weight_response_dto.dart';
import 'package:muta_app/user_app/features/user_profile/data/models/user_response_dto.dart';

class UserDatasource {
  final AppClient appClient;
  UserDatasource({required this.appClient});

  Future<dynamic> sendPhoneNumberVerificationCode({
    required String phoneNumber,
  }) async {
    final data = {'phoneNumber': phoneNumber};

    final response = await appClient.post(
      path: UserEndpoint.sendPhoneNumberVerificationCode,
      data: data,
    );

    return response;
  }

  Future<dynamic> updatePhoneNumber({
    required String phoneNumber,
    required String otp,
  }) async {
    final data = {'phoneNumber': phoneNumber, "code": otp};
    return await appClient.post(
      path: UserEndpoint.updatePhoneNumber,
      data: data,
    );
  }

  Future<LogWeightAndHeightResponseDto> logWeight({required num weight}) async {
    final data = {'value': weight, 'unit': "kg"};
    final response = await appClient.post(
      path: UserEndpoint.logWeight,
      data: data,
    );
    return LogWeightAndHeightResponseDto.fromJson(response['data']);
  }

  Future<LogWeightAndHeightResponseDto> logHeight({required num height}) async {
    final data = {'value': height, 'unit': 'ft'};
    final response = await appClient.post(
      path: UserEndpoint.logHeight,
      data: data,
    );
    return LogWeightAndHeightResponseDto.fromJson(response['data']);
  }

  Future<UserResponseDto> updateCoachProfile({
    String? firstName,
    String? lastName,
    String? location,
    String? gender,
    int? yearsOfExperience,
    List<String>? specialty,
  }) async {
    final data = {
      if (gender != null && gender.isNotEmpty) 'gender': gender,
      if (firstName != null && firstName.isNotEmpty) 'firstName': firstName,
      if (lastName != null && lastName.isNotEmpty) 'lastName': lastName,
      if (location != null && location.isNotEmpty) 'location': location,
      if (yearsOfExperience != null) 'yearsOfExperience': yearsOfExperience,
      if (specialty != null) 'specialty': specialty,
    };

    final response = await appClient.put(
      path: UserEndpoint.updateUser,
      data: data,
    );
    return UserResponseDto.fromJson(response['data']['data']);
  }

  Future<UserResponseDto> updateUserProfile({
    String? firstName,
    String? lastName,
    String? gender,
    List<String>? focusArea,
    int? age,
    double? weight,
    String? height,
  }) async {
    final data = {
      if (gender != null && gender.isNotEmpty) 'gender': gender,
      if (firstName != null && firstName.isNotEmpty) 'firstName': firstName,
      if (lastName != null && lastName.isNotEmpty) 'lastName': lastName,
      if (age != null && age > 0) 'age': age,
      if (focusArea != null) 'focusArea': focusArea,
      if (weight != null) 'weight': {'unit': 'kg', 'value': weight},
      if (height != null && height.isNotEmpty)
        'height': {'unit': 'ft', 'value': feetInchesToFeet(height)},
    };

    final response = await appClient.put(
      path: UserEndpoint.updateUser,
      data: data,
    );
    return UserResponseDto.fromJson(response['data']['data']);
  }

  Future<UserResponseDto> getUserAccount({String? userId}) async {
    final response = await appClient.get(
      path: UserEndpoint.getAccount,
      queryParameters: {"userId": ?userId},
      options: Options(
        receiveTimeout: Duration(seconds: 10),
        sendTimeout: Duration(seconds: 10),
      ),
    );
    return UserResponseDto.fromJson(response['data']['message']);
  }

  Future<void> updateProfileImage({
    required String imageUrl,
    required String publicId,
  }) async {
    final data = {
      'image': {"imageUrl": imageUrl, "publicId": publicId},
    };
    await appClient.put(path: UserEndpoint.updateProfileImage, data: data);
  }

  Future<dynamic> completeCoachOnboarding({
    required String firstName,
    required String lastName,
    required String gender,
    required int yearsOfExperience,
    required List<String> specialty,
    required String location,
  }) async {
    final data = {
      'firstName': firstName,
      'lastName': lastName,
      'gender': gender,
      'specialty': specialty,
      'location': location,
      'yearsOfExperience': yearsOfExperience,
    };
    await appClient.put(path: UserEndpoint.completeOnboarding, data: data);
  }

  Future<dynamic> completeOnboarding({
    required String name,
    required String? lastName,
    required String gender,
    required int? age,
    required List<String> focusArea,
    required FitnessLevel fitnessLevel,
    double? weight,
    String? height,
  }) async {
    final data = {
      'firstName': name,
      if (lastName != null && lastName.isEmpty) 'lastName': lastName,
      if (age != null) 'age': age,
      'gender': gender,
      'focusArea': focusArea,
      'fitnessLevel': switch (fitnessLevel) {
        FitnessLevel.advanced => 'advanced',
        FitnessLevel.beginner => 'beginner',
        FitnessLevel.intermediate => 'intermediate',
      },
      if (weight != null) 'weight': {'unit': 'kg', 'value': weight},
      if (height != null && height.isNotEmpty)
        'height': {'unit': 'ft', 'value': feetInchesToFeet(height)},
    };
    await appClient.put(path: UserEndpoint.completeOnboarding, data: data);
  }

  Future<dynamic> updateDeviceToken({required String deviceToken}) async {
    final data = {'deviceToken': deviceToken};

    final response = await appClient.put(
      path: UserEndpoint.updateDeviceToken,
      data: data,
    );
    return response;
  }

  Future<dynamic> changePassword({
    required String oldPassword,
    required String newPassword,
  }) async {
    final data = {'oldPassword': oldPassword, 'newPassword': newPassword};

    return await appClient.put(path: UserEndpoint.changePassword, data: data);
  }

  Future<dynamic> deleteUser() async {
    return await appClient.delete(path: UserEndpoint.deleteUser);
  }
}
