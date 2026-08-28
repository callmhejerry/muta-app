import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/user_app/features/workout_plans/domain/entities/daily_workout_plan_entity.dart';
import 'package:muta_app/user_app/features/workout_plans/domain/entities/workout_plan_entity.dart';

enum WorkoutPlanStatus { completed, initial, inProgress, notStarted }

class WorkoutDetailsBlocState {
  final WorkoutPlanEntity workoutPlanEntity;
  final WorkoutPlanStatus workoutPlanStatus;
  final List<DailyWorkoutPlanEntity> workoutPlanDays;

  final int selectedDayIndex;
  final int currentDayIndex;
  final StateStatus stateStatus;

  WorkoutDetailsBlocState({
    required this.workoutPlanEntity,
    required this.workoutPlanDays,
    this.currentDayIndex = 0,
    this.selectedDayIndex = 0,
    this.stateStatus = StateStatus.initial,
    this.workoutPlanStatus = WorkoutPlanStatus.initial,
  });

  WorkoutDetailsBlocState copyWith({
    WorkoutPlanEntity? workoutPlanEntity,
    List<DailyWorkoutPlanEntity>? workoutPlanDays,
    int? currentDayIndex,
    StateStatus? stateStatus,
    int? selectedDayIndex,
    WorkoutPlanStatus? workoutPlanStatus,
  }) {
    return WorkoutDetailsBlocState(
      workoutPlanStatus: workoutPlanStatus ?? this.workoutPlanStatus,
      workoutPlanEntity: workoutPlanEntity ?? this.workoutPlanEntity,
      workoutPlanDays: workoutPlanDays ?? this.workoutPlanDays,
      currentDayIndex: currentDayIndex ?? this.currentDayIndex,
      stateStatus: stateStatus ?? this.stateStatus,
      selectedDayIndex: selectedDayIndex ?? this.selectedDayIndex,
    );
  }
}
