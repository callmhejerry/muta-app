import 'package:muta_app/features/workout_plans/entities/workout_exercise_entity.dart';

class WorkoutPlanEntity {
  final String title;
  final String description;
  final List<WorkoutExerciseEntity> exercises;

  const WorkoutPlanEntity({
    required this.description,
    required this.exercises,
    required this.title,
  });

  static WorkoutPlanEntity sample = WorkoutPlanEntity(
    description:
        "The lower abdomen and hips are the most difficult areas of the body to reduce when we are on a diet. Even so, in this area, especially the legs as a whole, you can reduce weight even if you don't use tools.",
    exercises: List.generate(10, (index) => WorkoutExerciseEntity.sample),
    title: 'Lower Body Training',
  );
}
