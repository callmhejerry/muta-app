import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:muta_app/user_app/features/workout_plans/domain/entities/daily_workout_plan_entity.dart';
import 'package:muta_app/user_app/features/workout_plans/domain/entities/workout_category_entity.dart';

part 'workout_plan_entity.freezed.dart';

@freezed
abstract class WorkoutPlanEntity with _$WorkoutPlanEntity {
  const factory WorkoutPlanEntity({
    required String id,
    required String title,
    required String description,
    required WorkoutCategoryEntity category,
    required int caloriesToBurn,
    required int users,
    required int rating,
    required int averageTimeInMinutes,
    String? image,
    required List<DailyWorkoutPlanEntity> dailyWorkoutPlan,
  }) = _WorkoutPlanEntity;

  const WorkoutPlanEntity._();

  static WorkoutPlanEntity sample = WorkoutPlanEntity(
    image: null,
    id: '1234534',
    description:
        "The lower abdomen and hips are the most difficult areas of the body to reduce when we are on a diet.",
    dailyWorkoutPlan: List.generate(
      10,
      (index) => DailyWorkoutPlanEntity.sample,
    ),
    title: 'Lower Body Training',
    averageTimeInMinutes: 15,
    caloriesToBurn: 400,
    category: WorkoutCategoryEntity(
      id: '',
      name: '',
      description: '',
      image: null,
    ),
    rating: 1240,
    users: 1230,
  );
}
