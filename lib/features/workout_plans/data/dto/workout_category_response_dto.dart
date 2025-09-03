import 'package:muta_app/features/workout_plans/entities/workout_category_entity.dart';

class WorkoutCategoryResponseDto {
  final String id;
  final String title;

  WorkoutCategoryResponseDto({required this.id, required this.title});

  factory WorkoutCategoryResponseDto.fromJson(Map<String, dynamic> json) {
    return WorkoutCategoryResponseDto(id: json['_id'], title: json['title']);
  }

  static List<WorkoutCategoryResponseDto> toList(List categories) {
    return categories
        .map((e) => WorkoutCategoryResponseDto.fromJson(e))
        .toList();
  }

  WorkoutCategoryEntity toEntity() {
    return WorkoutCategoryEntity(id: id, title: title);
  }
}
