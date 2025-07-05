import 'package:flutter/widgets.dart';

class HealthNuggetEntity {
  final String id;
  final String healthNugget;
  final int likes;
  final int downloads;
  final int shares;
  final ValueNotifier<bool> hasLiked;

  HealthNuggetEntity({
    required this.downloads,
    required this.healthNugget,
    required this.likes,
    required this.shares,
    required bool hasLiked,
    required this.id,
  }) : hasLiked = ValueNotifier(hasLiked);

  static HealthNuggetEntity sample = HealthNuggetEntity(
    downloads: 8400,
    healthNugget:
        "Do you know that regular physical activity helps you feel healthier, more energized, and keeps your blood flowing?",
    likes: 2000,
    shares: 300,
    hasLiked: false,
    id: "sample id",
  );

  HealthNuggetEntity copyWith({int? likes, int? downloads, int? shares}) {
    return HealthNuggetEntity(
      downloads: downloads ?? this.downloads,
      healthNugget: healthNugget,
      likes: likes ?? this.likes,
      shares: shares ?? this.shares,
      hasLiked: hasLiked.value,
      id: id,
    );
  }
}
