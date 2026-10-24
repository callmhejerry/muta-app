// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ImageResponseDto _$ImageResponseDtoFromJson(Map<String, dynamic> json) =>
    _ImageResponseDto(
      imageUrl: json['imageUrl'] as String?,
      publicId: json['publicId'] as String?,
    );

Map<String, dynamic> _$ImageResponseDtoToJson(_ImageResponseDto instance) =>
    <String, dynamic>{
      'imageUrl': instance.imageUrl,
      'publicId': instance.publicId,
    };

_UserResponseDto _$UserResponseDtoFromJson(Map<String, dynamic> json) =>
    _UserResponseDto(
      focusArea: (json['focusArea'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      status: json['status'] as String,
      id: json['_id'] as String,
      phoneNumber: json['phoneNumber'] as String?,
      email: json['email'] as String,
      isRegistrationComplete: json['isRegistrationComplete'] as bool,
      isVerified: json['isVerified'] as bool,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      firstName: json['firstName'] as String?,
      lastName: json['lastName'] as String?,
      specialty: (json['specialty'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      yearsOfExperience: (json['yearsOfExperience'] as num?)?.toInt(),
      userType: json['userType'] as String,
      image: json['image'] == null
          ? null
          : ImageResponseDto.fromJson(json['image'] as Map<String, dynamic>),
      fitnessLevel: json['fitnessLevel'] as String?,
      gender: json['gender'] as String?,
      height: json['height'] as Map<String, dynamic>?,
      weight: json['weight'] as Map<String, dynamic>?,
      location: json['location'] as String?,
      age: (json['age'] as num?)?.toInt(),
      coachVerification: json['coachVerification'] == null
          ? null
          : CoachVerification.fromJson(
              json['coachVerification'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$UserResponseDtoToJson(_UserResponseDto instance) =>
    <String, dynamic>{
      'focusArea': instance.focusArea,
      'status': instance.status,
      '_id': instance.id,
      'phoneNumber': instance.phoneNumber,
      'email': instance.email,
      'isRegistrationComplete': instance.isRegistrationComplete,
      'isVerified': instance.isVerified,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'specialty': instance.specialty,
      'yearsOfExperience': instance.yearsOfExperience,
      'userType': instance.userType,
      'image': instance.image?.toJson(),
      'fitnessLevel': instance.fitnessLevel,
      'gender': instance.gender,
      'height': instance.height,
      'weight': instance.weight,
      'location': instance.location,
      'age': instance.age,
      'coachVerification': instance.coachVerification?.toJson(),
    };
