import 'dart:async';

import 'package:muta_app/core/enums/fitness_level.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/shared_features/shared/service/file_upload_datasource.dart';
import 'package:muta_app/user_app/features/user_profile/domain/entities/user_entity.dart';
import 'package:muta_app/user_app/features/user_profile/data/datasources/user_datasource.dart';
import 'package:muta_app/user_app/features/user_profile/data/datasources/user_local_datasource.dart';
import 'package:muta_app/user_app/features/user_profile/domain/repositories/user_repository.dart';

class UserRepositoryImpl implements IUserRepository {
  final UserDatasource userDatasource;
  final FileUploadDatasource fileUploadDatasource;
  final UserLocalDatasource userLocalDatasource;

  UserRepositoryImpl({
    required this.userDatasource,
    required this.userLocalDatasource,
    required this.fileUploadDatasource,
  });

  @override
  UserEntity? user;

  StreamController<UserEntity> userStreamController =
      StreamController.broadcast();

  @override
  Stream<UserEntity> get userStream => userStreamController.stream;

  @override
  Future<void> updateProfileImage({required String imageUrl}) async {
    final (image, publicId) = await fileUploadDatasource.uploadSingleImage(
      imageUrl: imageUrl,
    );
    await userDatasource.updateProfileImage(
      imageUrl: image,
      publicId: publicId,
    );
    final updatedUser = user?.copyWith(
      image: ImageEntity(imageUrl: image, publicId: publicId),
    );
    if (updatedUser != null) {
      saveUser(updatedUser);
    }
  }

  @override
  Future<void> sendPhoneNumberVerificationCode({
    required String phoneNumber,
  }) async {
    await userDatasource.sendPhoneNumberVerificationCode(
      phoneNumber: phoneNumber,
    );
  }

  @override
  Future<void> updatePhoneNumber({
    required String phoneNumber,
    required String otp,
  }) async {
    await userDatasource.updatePhoneNumber(phoneNumber: phoneNumber, otp: otp);
    if (user == null) return;

    final updatedUser = user!.copyWith(phoneNumber: phoneNumber);
    await saveUser(updatedUser);
  }

  @override
  Future<UserEntity> getAccount({bool forceRefresh = false}) async {
    if (user != null && !forceRefresh) {
      return user!;
    }

    if (!forceRefresh) {
      final userFromStorage = await userLocalDatasource.getUser();

      if (userFromStorage != null) {
        userStreamController.add(userFromStorage);
        user = userFromStorage;
        return userFromStorage;
      }
    }

    // if user from local storage is empty then fetch from api
    final response = await userDatasource.getUserAccount();
    await saveUser(response.toUserEntity());

    return user!;
  }

  @override
  Future<dynamic> updateCoachProfile({
    String? firstName,
    String? lasName,
    String? location,
    int? yearsOfExperience,
    List<String>? specialty,
    String? gender,
  }) async {
    final response = await userDatasource.updateCoachProfile(
      firstName: firstName,
      gender: gender,
      lastName: lasName,
      location: location,
      specialty: specialty,
      yearsOfExperience: yearsOfExperience,
    );
    final user = response.toUserEntity();
    await saveUser(user);
  }

  @override
  Future<dynamic> updateUserProfile({
    String? firstName,
    String? lasName,
    String? gender,
    int? age,
    List<String>? focusArea,
    String? height,
    double? weight,
  }) async {
    final response = await userDatasource.updateUserProfile(
      age: age,
      firstName: firstName,
      focusArea: focusArea,
      gender: gender,
      height: height,
      lastName: lasName,
      weight: weight,
    );
    final user = response.toUserEntity();

    await saveUser(user);
  }

  @override
  Future<UserEntity> completeCoachOnboarding({
    required String firstName,
    required String lastName,
    required String location,
    required String gender,
    required int yearsOfExperience,
    required List<String> specialty,
  }) async {
    await userDatasource.completeCoachOnboarding(
      firstName: firstName,
      lastName: lastName,
      gender: gender,
      yearsOfExperience: yearsOfExperience,
      specialty: specialty,
      location: location,
    );
    final userDto = await userDatasource.getUserAccount();
    return await saveUser(userDto.toUserEntity());
  }

  @override
  Future<UserEntity> completeOnboarding({
    required int? age,
    required String name,
    required String lastName,
    required String gender,
    required FitnessLevel fitnessLevel,
    required List<String> focusArea,
    String? height,
    double? weight,
  }) async {
    await userDatasource.completeOnboarding(
      name: name,
      gender: gender,
      age: age,
      lastName: lastName,
      focusArea: focusArea,
      fitnessLevel: fitnessLevel,
      height: height,
      weight: weight,
    );
    final userDto = await userDatasource.getUserAccount();
    return await saveUser(userDto.toUserEntity());
  }

  @override
  Future<UserEntity> saveUser(UserEntity user) async {
    await userLocalDatasource.saveUser(user);
    await AppConfig.setUserType(user.userType);
    this.user = user;
    userStreamController.add(user);
    return user;
  }

  @override
  Future<dynamic> updateDeviceToken({required String deviceToken}) async {
    return await userDatasource.updateDeviceToken(deviceToken: deviceToken);
  }

  @override
  Future<dynamic> changePassword({
    required String oldPassword,
    required String newPassword,
  }) async {
    return await userDatasource.changePassword(
      newPassword: newPassword,
      oldPassword: oldPassword,
    );
  }

  @override
  Future<void> deleteAccount() async {
    await userDatasource.deleteUser();
  }
}
