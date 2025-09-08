import 'package:muta_app/features/workout_plans/entities/daily_workout_plan_entity.dart';
import 'package:muta_app/features/workout_plans/entities/workout_category_entity.dart';

class WorkoutPlanEntity {
  final String id;
  final String title;
  final String description;
  final WorkoutCategoryEntity category;
  final int caloriesToBurn;
  final int users;
  final int rating;
  final int averageTimeInMinutes;
  final String? image;

  final List<DailyWorkoutPlanEntity> dailyWorkoutPlan;

  const WorkoutPlanEntity({
    required this.description,
    required this.dailyWorkoutPlan,
    required this.title,
    required this.averageTimeInMinutes,
    required this.caloriesToBurn,
    required this.category,
    required this.rating,
    required this.users,
    required this.image,
    required this.id,
  });

  static WorkoutPlanEntity sample = WorkoutPlanEntity(
    image: null,
    id: '1234534',
    description:
        "The lower abdomen and hips are the most difficult areas of the body to reduce when we are on a diet. Even so, in this area, especially the legs as a whole, you can reduce weight even if you don't use tools.",
    dailyWorkoutPlan: List.generate(
      10,
      (index) => DailyWorkoutPlanEntity.sample,
    ),
    title: 'Lower Body Training',
    averageTimeInMinutes: 15,
    caloriesToBurn: 400,
    category: WorkoutCategoryEntity.sample,
    rating: 1240,
    users: 1230,
  );
}
