import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/user_app/features/workout_plans/domain/entities/workout_plan_entity.dart';

class CoachRecommendedWorkoutplanBlocState {
  final String? errorMessage;
  final StateStatus stateStatus;
  final List<WorkoutPlanEntity> recommendedWorkouts;

  CoachRecommendedWorkoutplanBlocState({
    required this.errorMessage,
    required this.recommendedWorkouts,
    required this.stateStatus,
  });

  CoachRecommendedWorkoutplanBlocState copyWith({
    String? errorMessage,
    StateStatus? stateStatus,
    List<WorkoutPlanEntity>? recommendedWorkouts,
  }) {
    return CoachRecommendedWorkoutplanBlocState(
      errorMessage: errorMessage ?? this.errorMessage,
      recommendedWorkouts: recommendedWorkouts ?? this.recommendedWorkouts,
      stateStatus: stateStatus ?? this.stateStatus,
    );
  }
}
