// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'health_nugget_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HealthNuggetEntity _$HealthNuggetEntityFromJson(Map<String, dynamic> json) =>
    _HealthNuggetEntity(
      id: json['id'] as String,
      healthNugget: json['healthNugget'] as String,
      likes: (json['likes'] as num).toInt(),
      downloads: (json['downloads'] as num).toInt(),
      shares: (json['shares'] as num).toInt(),
      hasLiked: json['hasLiked'] as bool,
    );

Map<String, dynamic> _$HealthNuggetEntityToJson(_HealthNuggetEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'healthNugget': instance.healthNugget,
      'likes': instance.likes,
      'downloads': instance.downloads,
      'shares': instance.shares,
      'hasLiked': instance.hasLiked,
    };
