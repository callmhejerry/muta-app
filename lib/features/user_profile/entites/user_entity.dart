import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/features/user_profile/entites/user_profile_entity.dart';

enum SignInMethod { google, apple, emailAndPassword }

class ImageEntity {
  final String? imageUrl;
  final String? publicId;

  const ImageEntity({required this.imageUrl, required this.publicId});

  factory ImageEntity.fromJson(Map<String, dynamic> json) {
    return ImageEntity(imageUrl: json['imageUrl'], publicId: json['publicId']);
  }

  ImageEntity copyWith(String? imageUrl) {
    return ImageEntity(imageUrl: imageUrl ?? this.imageUrl, publicId: publicId);
  }

  Map<String, dynamic> toJson() {
    return {'imageUrl': imageUrl, 'publicId': publicId};
  }
}

class UserEntity {
  final String id;
  final String? firstName;
  final String? lastName;
  final String? phoneNumber;
  final String email;
  final ImageEntity? image;
  final bool isVerified;
  final bool isRegistrationComplete;
  final UserType userType;
  final ProfileEntity profileEntity;
  SignInMethod signInMethod;

  UserEntity({
    required this.phoneNumber,
    required this.email,
    required this.id,
    required this.image,
    required this.isRegistrationComplete,
    required this.isVerified,
    required this.profileEntity,
    required this.userType,
    required this.firstName,
    required this.lastName,
    this.signInMethod = SignInMethod.emailAndPassword,
  });

  factory UserEntity.fromJson(Map<String, dynamic> json) {
    final UserType userType = switch ((json['userType'] as String?)
        ?.toLowerCase()) {
      'user' => UserType.user,
      'coach' => UserType.coach,
      _ => UserType.user,
    };

    late final ProfileEntity profileEntity;
    switch (userType) {
      case UserType.user:
        profileEntity = UserProfileEntity.fromJson(json['profileEntity']);
        break;
      case UserType.coach:
        profileEntity = CoachProfileEntity.fromJson(json['profileEntity']);
    }

    return UserEntity(
      signInMethod: json['signInMethod'] != null
          ? SignInMethod.values.byName(json['signInMethod'] as String)
          : SignInMethod.emailAndPassword,
      id: json['id'] as String,
      phoneNumber: json['phoneNumber'],
      firstName: json['firstName'] as String,
      lastName: json['lastName'],
      userType: userType,
      email: json['email'] as String,
      image: json['image'] != null
          ? ImageEntity.fromJson(json['image'])
          : null, // nullable
      isVerified: json['isVerified'] as bool,
      isRegistrationComplete: json['isRegistrationComplete'] as bool,
      profileEntity: profileEntity,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'firstName': firstName,
    'lastName': lastName,
    'email': email,
    'phoneNumber': phoneNumber,
    'image': image?.toJson(),
    'userType': userType.name,
    'profileEntity': profileEntity.toJson(),
    'isVerified': isVerified,
    'isRegistrationComplete': isRegistrationComplete,
    'signInMethod': signInMethod.name,
  };

  UserEntity copyWith({
    String? lastName,
    String? firstName,
    String? imageUrl,
    String? phoneNumber,
  }) {
    return UserEntity(
      email: email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      id: id,
      image: image?.copyWith(imageUrl),
      userType: userType,
      profileEntity: profileEntity,
      isRegistrationComplete: isRegistrationComplete,
      isVerified: isVerified,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
    );
  }

  bool get isCoachVerified =>
      (profileEntity is CoachProfileEntity &&
      (profileEntity as CoachProfileEntity).coachVerification?.status ==
          .accepted);

  static List<UserEntity> fromList(List users) {
    return users.map((user) => UserEntity.fromJson(user)).toList();
  }
}
