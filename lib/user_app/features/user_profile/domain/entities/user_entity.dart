import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/user_app/features/user_profile/domain/entities/user_profile_entity.dart';

part 'user_entity.freezed.dart';
part 'user_entity.g.dart';

enum SignInMethod { google, apple, emailAndPassword }

@freezed
abstract class ImageEntity with _$ImageEntity {
  const factory ImageEntity({String? imageUrl, String? publicId}) =
      _ImageEntity;

  factory ImageEntity.fromJson(Map<String, dynamic> json) =>
      _$ImageEntityFromJson(json);
}

@freezed
abstract class UserEntity with _$UserEntity {
  const UserEntity._();

  const factory UserEntity({
    required String id,
    String? firstName,
    String? lastName,
    String? phoneNumber,
    required String email,
    ImageEntity? image,
    required bool isVerified,
    required bool isRegistrationComplete,
    required UserType userType,
    required ProfileEntity profileEntity,
    @Default(SignInMethod.emailAndPassword) SignInMethod signInMethod,
  }) = _UserEntity;

  factory UserEntity.fromJson(Map<String, dynamic> json) =>
      _$UserEntityFromJson(json);

  bool get isCoachVerified =>
      (profileEntity is CoachProfileEntity &&
      (profileEntity as CoachProfileEntity).coachVerification?.status ==
          CoachVerificationStatus.accepted);

  static List<UserEntity> fromList(List users) {
    return users
        .map((user) => UserEntity.fromJson(user as Map<String, dynamic>))
        .toList();
  }
}
