// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'call_user_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CallUserEntity _$CallUserEntityFromJson(Map<String, dynamic> json) =>
    _CallUserEntity(
      userId: json['userId'] as String,
      userName: json['userName'] as String,
      imageUrl: json['imageUrl'] as String?,
    );

Map<String, dynamic> _$CallUserEntityToJson(_CallUserEntity instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'userName': instance.userName,
      'imageUrl': instance.imageUrl,
    };
