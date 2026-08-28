import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:muta_app/core/enums/fitness_level.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/user_app/features/user_profile/domain/entities/user_entity.dart';
import 'package:muta_app/user_app/features/user_profile/domain/entities/user_profile_entity.dart';

part 'user_response_dto.freezed.dart';
part 'user_response_dto.g.dart';

@freezed
abstract class ImageResponseDto with _$ImageResponseDto {
  const factory ImageResponseDto({String? imageUrl, String? publicId}) =
      _ImageResponseDto;

  factory ImageResponseDto.fromJson(Map<String, dynamic> json) =>
      _$ImageResponseDtoFromJson(json);
}

@freezed
abstract class UserResponseDto with _$UserResponseDto {
  const UserResponseDto._();

  const factory UserResponseDto({
    List<String>? focusArea,
    required String status,
    @JsonKey(name: '_id') required String id,
    String? phoneNumber,
    required String email,
    required bool isRegistrationComplete,
    required bool isVerified,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? firstName,
    String? lastName,
    List<String>? specialty,
    int? yearsOfExperience,
    required String userType,
    ImageResponseDto? image,
    String? fitnessLevel,
    String? gender,
    Map<String, dynamic>? height,
    Map<String, dynamic>? weight,
    String? location,
    int? age,
    CoachVerification? coachVerification,
  }) = _UserResponseDto;

  factory UserResponseDto.fromJson(Map<String, dynamic> json) =>
      _$UserResponseDtoFromJson(json);

  static List<UserResponseDto> toList(List users) {
    return users
        .map((user) => UserResponseDto.fromJson(user as Map<String, dynamic>))
        .toList();
  }

  UserEntity toUserEntity() {
    final UserType type = switch (userType.toLowerCase()) {
      'user' => UserType.user,
      'coach' => UserType.coach,
      _ => UserType.user,
    };

    late final ProfileEntity profileEntity;
    switch (type) {
      case UserType.user:
        profileEntity = ProfileEntity.userProfile(
          age: age?.toString() ?? 'nil',
          fitnessGoal: focusArea ?? [],
          fitnessLevel: fitnessLevel != null
              ? FitnessLevel.fromJson(fitnessLevel!)
              : FitnessLevel.beginner,
          gender: gender ?? 'nill',
          height: height,
          weight: weight,
        );
        break;
      case UserType.coach:
        profileEntity = ProfileEntity.coachProfile(
          gender: gender ?? 'nill',
          location: location ?? 'nill',
          specialty: specialty ?? [],
          coachVerification: coachVerification,
          yearsOfExperience: yearsOfExperience?.toString() ?? 'nill',
        );
        break;
    }

    return UserEntity(
      phoneNumber: phoneNumber,
      email: email,
      id: id,
      image: image != null
          ? ImageEntity(imageUrl: image!.imageUrl, publicId: image!.publicId)
          : null,
      isRegistrationComplete: isRegistrationComplete,
      isVerified: isVerified,
      firstName: firstName ?? '',
      lastName: lastName ?? '',
      userType: type,
      profileEntity: profileEntity,
    );
  }
}
