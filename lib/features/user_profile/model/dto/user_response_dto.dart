import 'package:muta_app/features/user_profile/entites/user_entity.dart';

class UserResponseDto {
  final List<String> focusArea;
  final String status;
  final String id;
  final String email;
  final String image;
  final bool isRegistrationComplete;
  final bool isVerified;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? firstName;
  final String? lastName;

  UserResponseDto({
    required this.createdAt,
    required this.email,
    required this.focusArea,
    required this.id,
    required this.image,
    required this.isRegistrationComplete,
    required this.isVerified,
    required this.status,
    required this.firstName,
    required this.lastName,
    required this.updatedAt,
  });

  factory UserResponseDto.fromJson(Map<String, dynamic> json) {
    return UserResponseDto(
      createdAt: DateTime.tryParse(json['createdAt']),
      email: json['email'],
      firstName: json['firstName'] as String?,
      lastName: json['lastName'],
      focusArea: List<String>.from(json['focusArea']),
      id: json['_id'],
      image: json['image']['imageUrl'],
      isRegistrationComplete: json['isRegistrationComplete'],
      isVerified: json['isVerified'],
      status: json['status'],
      updatedAt: DateTime.tryParse(json['updatedAt']),
    );
  }

  UserEntity toUserEntity() {
    return UserEntity(
      email: email,
      id: id,
      image: image,
      isRegistrationComplete: isRegistrationComplete,
      isVerified: isVerified,
      firstName: firstName ?? '',
      lastName: lastName ?? '',
    );
  }
}
