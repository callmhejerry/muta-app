import 'package:json_annotation/json_annotation.dart';
import 'package:muta_app/features/workout_plans/domain/entities/workout_category_entity.dart';

part 'workout_category_response_dto.g.dart';

@JsonSerializable(createToJson: false)
class WorkoutCategoryResponseDto {
  @JsonKey(name: '_id')
  final String id;
  
  final String title;

  WorkoutCategoryResponseDto({required this.id, required this.title});

  factory WorkoutCategoryResponseDto.fromJson(Map<String, dynamic> json) => _$WorkoutCategoryResponseDtoFromJson(json);

  static List<WorkoutCategoryResponseDto> toList(List categories) {
    return categories
        .map((e) => WorkoutCategoryResponseDto.fromJson(e))
        .toList();
  }

  WorkoutCategoryEntity toEntity() {
    return WorkoutCategoryEntity(id: id, name: title, description: '', image: null);
  }
}
