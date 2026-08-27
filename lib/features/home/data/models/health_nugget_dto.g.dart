// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'health_nugget_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HealthNuggetDto _$HealthNuggetDtoFromJson(Map<String, dynamic> json) =>
    HealthNuggetDto(
      createdAt: json['createdAt'] as String,
      downloads: (json['downloads'] as num).toInt(),
      id: json['id'] as String,
      likes: (json['likes'] as num).toInt(),
      shares: (json['shares'] as num).toInt(),
      title: json['title'] as String,
      hasLiked: json['hasLiked'] as bool,
      updatedAt: json['updatedAt'] as String,
    );
