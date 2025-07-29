import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/features/workout_plans/entities/daily_workout_plan_entity.dart';
import 'package:muta_app/features/workout_plans/entities/workout_plan_entity.dart';

class WorkoutDetailsBlocState {
  final WorkoutPlanEntity workoutPlanEntity;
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
  });

  WorkoutDetailsBlocState copyWith({
    WorkoutPlanEntity? workoutPlanEntity,
    List<DailyWorkoutPlanEntity>? workoutPlanDays,
    int? currentDayIndex,
    StateStatus? stateStatus,
    int? selectedDayIndex,
  }) {
    return WorkoutDetailsBlocState(
      workoutPlanEntity: workoutPlanEntity ?? this.workoutPlanEntity,
      workoutPlanDays: workoutPlanDays ?? this.workoutPlanDays,
      currentDayIndex: currentDayIndex ?? this.currentDayIndex,
      stateStatus: stateStatus ?? this.stateStatus,
      selectedDayIndex: selectedDayIndex ?? this.selectedDayIndex,
    );
  }
}
