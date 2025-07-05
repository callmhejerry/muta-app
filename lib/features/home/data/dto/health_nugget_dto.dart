import 'package:muta_app/features/home/entities/health_nugget_entity.dart';

class HealthNuggetDto {
  final int downloads;
  final String id;
  final String title;
  final int shares;
  final int likes;
  final bool hasLiked;
  final String createdAt;
  final String updatedAt;

  HealthNuggetDto({
    required this.createdAt,
    required this.downloads,
    required this.id,
    required this.likes,
    required this.shares,
    required this.title,
    required this.hasLiked,
    required this.updatedAt,
  });

  factory HealthNuggetDto.fromJson(Map<String, dynamic> json) {
    return HealthNuggetDto(
      createdAt: json['nugget']['createdAt'],
      downloads: json['nugget']['downloads'],
      id: json['nugget']['_id'],
      likes: json['nugget']['likes'],
      shares: json['nugget']['shares'],
      title: json['nugget']['title'],
      updatedAt: json['nugget']['updatedAt'],
      hasLiked: json['hasLiked'],
    );
  }

  HealthNuggetEntity toHealthNuggetEntity() {
    return HealthNuggetEntity(
      downloads: downloads,
      healthNugget: title,
      likes: likes,
      shares: shares,
      hasLiked: hasLiked,
      id: id,
    );
  }
}
