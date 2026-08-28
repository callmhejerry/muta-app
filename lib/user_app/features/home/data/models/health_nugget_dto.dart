import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:muta_app/user_app/features/home/domain/entities/health_nugget_entity.dart';

part 'health_nugget_dto.freezed.dart';
part 'health_nugget_dto.g.dart';

@Freezed(toJson: false)
abstract class HealthNuggetDto with _$HealthNuggetDto {
  const HealthNuggetDto._();

  const factory HealthNuggetDto({
    required String createdAt,
    required int downloads,
    required String id,
    required int likes,
    required int shares,
    required String title,
    required bool hasLiked,
    required String updatedAt,
  }) = _HealthNuggetDto;

  factory HealthNuggetDto.fromJson(Map<String, dynamic> json) =>
      _$HealthNuggetDtoFromJson(json);

  static HealthNuggetDto fromCustomJson(Map<String, dynamic> json) {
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

  HealthNuggetEntity toEntity() {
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
