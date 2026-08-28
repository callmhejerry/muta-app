import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:muta_app/user_app/features/workout_plans/domain/entities/workout_category_entity.dart';

part 'workout_category_response_dto.freezed.dart';
part 'workout_category_response_dto.g.dart';

@Freezed(toJson: false)
abstract class WorkoutCategoryResponseDto with _$WorkoutCategoryResponseDto {
  const WorkoutCategoryResponseDto._();

  const factory WorkoutCategoryResponseDto({
    @JsonKey(name: '_id') required String id,
    required String title,
  }) = _WorkoutCategoryResponseDto;

  factory WorkoutCategoryResponseDto.fromJson(Map<String, dynamic> json) =>
      _$WorkoutCategoryResponseDtoFromJson(json);

  static List<WorkoutCategoryResponseDto> toList(List categories) {
    return categories
        .map(
          (e) => WorkoutCategoryResponseDto.fromJson(e as Map<String, dynamic>),
        )
        .toList();
  }

  WorkoutCategoryEntity toEntity() {
    return WorkoutCategoryEntity(
      id: id,
      name: title,
      description: '',
      image: null,
    );
  }
}
