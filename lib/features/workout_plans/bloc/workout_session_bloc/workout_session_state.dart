import 'package:muta_app/features/workout_plans/entities/workout_exercise_entity.dart';
import 'package:muta_app/features/workout_plans/entities/workout_plan_entity.dart';

enum WorkoutExerciseInstructionType { animation, coachGuide }

sealed class WorkoutSessionState {
  final WorkoutPlanEntity workoutPlanEntity;
  final WorkoutExerciseInstructionType instructionType;
  int currentIndex;

  WorkoutSessionState({
    required this.currentIndex,
    required this.instructionType,
    required this.workoutPlanEntity,
  });
}

class WorkoutSessionInitialState extends WorkoutSessionState {
  WorkoutSessionInitialState({
    required super.currentIndex,
    required super.instructionType,
    required super.workoutPlanEntity,
  });
}

class WorkoutSessionInProgressState extends WorkoutSessionState {
  WorkoutSessionInProgressState({
    required super.workoutPlanEntity,
    required super.currentIndex,
    required super.instructionType,
  });

  WorkoutSessionInProgressState copyWith({
    int? currentIndex,
    WorkoutExerciseInstructionType? instructionType,
  }) {
    return WorkoutSessionInProgressState(
      workoutPlanEntity: workoutPlanEntity,
      currentIndex: currentIndex ?? this.currentIndex,
      instructionType: instructionType ?? this.instructionType,
    );
  }
}

class WorkoutSessionRestingState extends WorkoutSessionState {
  WorkoutSessionRestingState({
    required super.currentIndex,
    required super.workoutPlanEntity,
    required super.instructionType,
  });

  WorkoutSessionRestingState copyWith({
    int? currentIndex,
    WorkoutExerciseInstructionType? instructionType,
  }) {
    return WorkoutSessionRestingState(
      currentIndex: currentIndex ?? this.currentIndex,
      workoutPlanEntity: workoutPlanEntity,
      instructionType: instructionType ?? this.instructionType,
    );
  }
}
