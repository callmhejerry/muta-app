import 'dart:async';
import 'package:muta_app/core/enums/fitness_level.dart';
import 'package:muta_app/user_app/features/user_profile/domain/entities/user_entity.dart';

abstract class IUserRepository {
  UserEntity? get user;
  Stream<UserEntity> get userStream;

  Future<void> updateProfileImage({required String imageUrl});

  Future<void> sendPhoneNumberVerificationCode({required String phoneNumber});

  Future<void> updatePhoneNumber({
    required String phoneNumber,
    required String otp,
  });

  Future<UserEntity> getAccount({bool forceRefresh = false});

  Future<dynamic> updateCoachProfile({
    String? firstName,
    String? lasName,
    String? location,
    int? yearsOfExperience,
    List<String>? specialty,
    String? gender,
  });

  Future<dynamic> updateUserProfile({
    String? firstName,
    String? lasName,
    String? gender,
    int? age,
    List<String>? focusArea,
    String? height,
    double? weight,
  });

  Future<UserEntity> completeCoachOnboarding({
    required String firstName,
    required String lastName,
    required String location,
    required String gender,
    required int yearsOfExperience,
    required List<String> specialty,
  });

  Future<UserEntity> completeOnboarding({
    required int? age,
    required String name,
    required String lastName,
    required String gender,
    required FitnessLevel fitnessLevel,
    required List<String> focusArea,
    String? height,
    double? weight,
  });

  Future<UserEntity> saveUser(UserEntity user);

  Future<dynamic> updateDeviceToken({required String deviceToken});

  Future<dynamic> changePassword({
    required String oldPassword,
    required String newPassword,
  });

  Future<void> deleteAccount();
}
