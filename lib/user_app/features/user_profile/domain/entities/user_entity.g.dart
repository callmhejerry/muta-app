// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ImageEntity _$ImageEntityFromJson(Map<String, dynamic> json) => _ImageEntity(
  imageUrl: json['imageUrl'] as String?,
  publicId: json['publicId'] as String?,
);

Map<String, dynamic> _$ImageEntityToJson(_ImageEntity instance) =>
    <String, dynamic>{
      'imageUrl': instance.imageUrl,
      'publicId': instance.publicId,
    };

_UserEntity _$UserEntityFromJson(Map<String, dynamic> json) => _UserEntity(
  id: json['id'] as String,
  firstName: json['firstName'] as String?,
  lastName: json['lastName'] as String?,
  phoneNumber: json['phoneNumber'] as String?,
  email: json['email'] as String,
  image: json['image'] == null
      ? null
      : ImageEntity.fromJson(json['image'] as Map<String, dynamic>),
  isVerified: json['isVerified'] as bool,
  isRegistrationComplete: json['isRegistrationComplete'] as bool,
  userType: $enumDecode(_$UserTypeEnumMap, json['userType']),
  profileEntity: ProfileEntity.fromJson(
    json['profileEntity'] as Map<String, dynamic>,
  ),
  signInMethod:
      $enumDecodeNullable(_$SignInMethodEnumMap, json['signInMethod']) ??
      SignInMethod.emailAndPassword,
);

Map<String, dynamic> _$UserEntityToJson(_UserEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'phoneNumber': instance.phoneNumber,
      'email': instance.email,
      'image': instance.image?.toJson(),
      'isVerified': instance.isVerified,
      'isRegistrationComplete': instance.isRegistrationComplete,
      'userType': _$UserTypeEnumMap[instance.userType]!,
      'profileEntity': instance.profileEntity.toJson(),
      'signInMethod': _$SignInMethodEnumMap[instance.signInMethod]!,
    };

const _$UserTypeEnumMap = {UserType.user: 'user', UserType.coach: 'coach'};

const _$SignInMethodEnumMap = {
  SignInMethod.google: 'google',
  SignInMethod.apple: 'apple',
  SignInMethod.emailAndPassword: 'emailAndPassword',
};
