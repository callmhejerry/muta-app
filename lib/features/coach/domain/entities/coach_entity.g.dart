// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'coach_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CoachEntity _$CoachEntityFromJson(Map<String, dynamic> json) => _CoachEntity(
  id: json['id'] as String,
  firstName: json['firstName'] as String,
  lastName: json['lastName'] as String,
  location: json['location'] as String,
  gender: json['gender'] as String,
  image: json['image'] as String?,
  specialties: (json['specialties'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  yoe: (json['yoe'] as num).toInt(),
  isVerified: json['isVerified'] as bool,
);

Map<String, dynamic> _$CoachEntityToJson(_CoachEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'location': instance.location,
      'gender': instance.gender,
      'image': instance.image,
      'specialties': instance.specialties,
      'yoe': instance.yoe,
      'isVerified': instance.isVerified,
    };
