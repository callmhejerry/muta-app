import 'package:dio/dio.dart';
import 'package:muta_app/client/app_client.dart';
import 'package:muta_app/core/enums/fitness_level.dart';
import 'package:muta_app/features/user_profile/model/datasource/user_endpoint.dart';
import 'package:muta_app/features/user_profile/model/dto/user_response_dto.dart';

class UserDatasource {
  final AppClient appClient;
  UserDatasource({required this.appClient});

  Future<UserResponseDto> getUserAccount() async {
    final response = await appClient.get(
      path: UserEndpoint.getAccount,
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
    required String lastName,
    required String gender,
    required int age,
    required List<String> focusArea,
    required FitnessLevel fitnessLevel,
    String? weight,
    String? height,
  }) async {
    final data = {
      'firstName': name,
      'lastName': lastName,
      'age': age,
      'gender': gender,
      'focusArea': focusArea,
      'fitnessLevel': switch (fitnessLevel) {
        FitnessLevel.advance => 'advance',
        FitnessLevel.beginner => 'beginner',
        FitnessLevel.intermediate => 'intermediate',
      },
      if (weight != null) 'weight': weight,
      if (height != null && height.isNotEmpty) 'height': '"$height"',
    };
    await appClient.put(path: UserEndpoint.completeOnboarding, data: data);
  }
}
