import 'package:freezed_annotation/freezed_annotation.dart';

part 'workout_category_entity.freezed.dart';

@freezed
abstract class WorkoutCategoryEntity with _$WorkoutCategoryEntity {
  const factory WorkoutCategoryEntity({
    required String id,
    required String name,
    required String description,
    required String? image,
  }) = _WorkoutCategoryEntity;
  const WorkoutCategoryEntity._();
  static WorkoutCategoryEntity sample = const WorkoutCategoryEntity(id: '', name: '', description: '', image: null);
}
