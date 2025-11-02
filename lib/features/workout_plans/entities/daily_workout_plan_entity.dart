import 'package:flutter/material.dart';
import 'package:muta_app/features/workout_plans/entities/workout_exercise_entity.dart';

class DailyWorkoutPlanEntity extends ChangeNotifier {
  final String id;
  final int dayNumber;
  final String? dayLabel;
  final String? dateLabel;
  final DateTime date;
  final List<WorkoutExerciseEntity> exercises;

  bool get isCompleted {
    for (var exercise in exercises) {
      if (!exercise.isCompleted) {
        return false;
      }
    }
    return true;
  }

  void markAllExercisesAsCompleted() {
    for (var ex in exercises) {
      ex.isCompleted = true;
    }
    notifyListeners();
  }

  DailyWorkoutPlanEntity({
    required this.dayNumber,
    required this.dateLabel,
    required this.dayLabel,
    required this.exercises,
    required this.date,
    required this.id,
  });

  int getNumberOfExercisesCompleted() {
    int completed = 0;
    for (var exercise in exercises) {
      if (exercise.isCompleted) {
        completed += 1;
      }
    }
    return completed;
  }

  static DailyWorkoutPlanEntity sample = DailyWorkoutPlanEntity(
    dayNumber: 0,
    dateLabel: "Day 1",
    dayLabel: "Day 2",
    id: '1232434343',
    exercises: List.generate(10, (index) {
      return WorkoutExerciseEntity.sample;
    }),
    date: DateTime.now(),
  );
}
