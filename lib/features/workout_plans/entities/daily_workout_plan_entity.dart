import 'package:flutter/material.dart';
import 'package:muta_app/features/workout_plans/entities/workout_exercise_entity.dart';

class DailyWorkoutPlanEntity extends ChangeNotifier {
  final String id;
  final int dayNumber;
  final DateTime date;
  final List<WorkoutExerciseEntity> exercises;
  bool isCompleted;

  DailyWorkoutPlanEntity({
    required this.dayNumber,
    required this.exercises,
    required this.date,
    required this.isCompleted,
    required this.id,
  });

  static DailyWorkoutPlanEntity sample = DailyWorkoutPlanEntity(
    isCompleted: false,
    dayNumber: 0,
    id: '1232434343',
    exercises: List.generate(10, (index) {
      return WorkoutExerciseEntity.sample;
    }),
    date: DateTime.now(),
  );

  void toggleCompletion() {
    isCompleted = !isCompleted;
    notifyListeners();
  }
}
