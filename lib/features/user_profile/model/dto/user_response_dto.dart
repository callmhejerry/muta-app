import 'package:muta_app/core/enums/fitness_level.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/features/user_profile/entites/user_entity.dart';
import 'package:muta_app/features/user_profile/entites/user_profile_entity.dart';

class ImageResponseDto {
  final String? imageUrl;
  final String? publicId;

  ImageResponseDto({this.imageUrl, this.publicId});

  factory ImageResponseDto.fromJson(Map<String, dynamic> json) {
    return ImageResponseDto(
      imageUrl: json['imageUrl'],
      publicId: json['publicId'],
    );
  }
}

class UserResponseDto {
  final List<String>? focusArea;
  final String status;
  final String id;
  final String? phoneNumber;
  final String email;
  final bool isRegistrationComplete;
  final bool isVerified;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? firstName;
  final String? lastName;
  final List<String>? specialty;
  final int? yearsOfExperience;
  final String userType;
  final ImageResponseDto? image;
  final String? fitnessLevel;
  final String? gender;
  final Map<String, dynamic>? height;
  final Map<String, dynamic>? weight;
  final String? location;
  final int? age;
  final CoachVerification? coachVerification;

  UserResponseDto({
    required this.age,
    required this.createdAt,
    required this.email,
    required this.focusArea,
    required this.phoneNumber,
    required this.id,
    required this.location,
    required this.isRegistrationComplete,
    required this.isVerified,
    required this.status,
    required this.firstName,
    required this.lastName,
    required this.updatedAt,
    required this.image,
    required this.fitnessLevel,
    required this.gender,
    required this.height,
    required this.specialty,
    required this.userType,
    required this.weight,
    required this.yearsOfExperience,
    required this.coachVerification,
  });

  factory UserResponseDto.fromJson(Map<String, dynamic> json) {
    return UserResponseDto(
      phoneNumber: json['phoneNumber'],
      age: json['age'],
      createdAt: DateTime.tryParse(json['createdAt']),
      email: json['email'],
      firstName: json['firstName'] as String?,
      lastName: json['lastName'],
      focusArea: json['focusArea'] == null
          ? null
          : List<String>.from(json['focusArea']),
      id: json['_id'],
      image: json['image'] == null
          ? null
          : ImageResponseDto.fromJson(json['image']),
      isRegistrationComplete: json['isRegistrationComplete'],
      isVerified: json['isVerified'],
      status: json['status'],
      fitnessLevel: json['fitnessLevel'],
      gender: json['gender'],
      height: json['height'],
      specialty: json['specialty'] == null
          ? null
          : List<String>.from(json['specialty']),
      userType: json['userType'],
      location: json['location'],
      weight: json['weight'],
      yearsOfExperience: json['yearsOfExperience'],
      updatedAt: DateTime.tryParse(json['updatedAt']),
      coachVerification: json['coachVerification'] == null
          ? null
          : CoachVerification.fromJson(json['coachVerification']),
    );
  }

  static List<UserResponseDto> toList(List users) {
    return users.map((user) => UserResponseDto.fromJson(user)).toList();
  }

  UserEntity toUserEntity() {
    final UserType userType = switch (this.userType.toLowerCase()) {
      'user' => UserType.user,
      'coach' => UserType.coach,
      _ => UserType.user,
    };

    late final ProfileEntity profileEntity;
    switch (userType) {
      case UserType.user:
        profileEntity = UserProfileEntity(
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
        profileEntity = CoachProfileEntity(
          gender: gender ?? 'nill',
          location: location ?? 'nill',
          specialty: specialty ?? [],
          coachVerification: coachVerification!,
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
      userType: userType,
      profileEntity: profileEntity,
    );
  }
}
