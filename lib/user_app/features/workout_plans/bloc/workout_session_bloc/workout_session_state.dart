import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/user_app/features/workout_plans/domain/entities/daily_workout_plan_entity.dart';

enum WorkoutExerciseInstructionType { animation, coachGuide }

sealed class WorkoutSessionState {
  final DailyWorkoutPlanEntity workoutPlanEntity;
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

class WorkoutSessionCompletedState extends WorkoutSessionState {
  WorkoutSessionCompletedState({
    required super.currentIndex,
    required super.instructionType,
    required super.workoutPlanEntity,
  });
}

class WorkoutSessionInProgressState extends WorkoutSessionState {
  final StateStatus stateStatus;
  final String? errorMessage;
  final dynamic error;
  WorkoutSessionInProgressState({
    required super.workoutPlanEntity,
    required super.currentIndex,
    required super.instructionType,
    required this.stateStatus,
    this.error,
    this.errorMessage,
  });

  WorkoutSessionInProgressState copyWith({
    int? currentIndex,
    WorkoutExerciseInstructionType? instructionType,
    StateStatus? stateStatus,
    String? errorMessage,
    dynamic error,
  }) {
    return WorkoutSessionInProgressState(
      stateStatus: stateStatus ?? this.stateStatus,
      workoutPlanEntity: workoutPlanEntity,
      currentIndex: currentIndex ?? this.currentIndex,
      instructionType: instructionType ?? this.instructionType,
      error: error ?? this.error,
      errorMessage: errorMessage ?? this.errorMessage,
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
