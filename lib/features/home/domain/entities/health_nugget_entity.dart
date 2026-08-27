import 'package:freezed_annotation/freezed_annotation.dart';

part 'health_nugget_entity.freezed.dart';
part 'health_nugget_entity.g.dart';

@freezed
abstract class HealthNuggetEntity with _$HealthNuggetEntity {
  const factory HealthNuggetEntity({
    required String id,
    required String healthNugget,
    required int likes,
    required int downloads,
    required int shares,
    required bool hasLiked,
  }) = _HealthNuggetEntity;

  factory HealthNuggetEntity.fromJson(Map<String, dynamic> json) => _$HealthNuggetEntityFromJson(json);

  const HealthNuggetEntity._();

  static HealthNuggetEntity sample = const HealthNuggetEntity(
    downloads: 8400,
    healthNugget: "Do you know that regular physical activity helps you feel healthier, more energized, and keeps your blood flowing?",
    likes: 2000,
    shares: 300,
    hasLiked: false,
    id: "sample id",
  );
}
