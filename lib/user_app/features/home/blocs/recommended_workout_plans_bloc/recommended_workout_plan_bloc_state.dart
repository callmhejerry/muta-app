import 'package:muta_app/core/enums/state_status.dart';

import 'package:muta_app/user_app/features/workout_plans/domain/entities/workout_plan_entity.dart';

class RecommendedWorkoutPlanBlocState {
  final List<WorkoutPlanEntity> recommendedWorkoutPlans;
  final List<WorkoutPlanEntity> popularWorkoutPlans;
  final StateStatus stateStatus;

  RecommendedWorkoutPlanBlocState({
    required this.recommendedWorkoutPlans,
    required this.popularWorkoutPlans,
    required this.stateStatus,
  });

  RecommendedWorkoutPlanBlocState copyWith({
    StateStatus? stateStatus,
    List<WorkoutPlanEntity>? recommendedWorkoutPlans,
    List<WorkoutPlanEntity>? popularWorkoutPlans,
  }) {
    return RecommendedWorkoutPlanBlocState(
      popularWorkoutPlans: popularWorkoutPlans ?? this.popularWorkoutPlans,
      recommendedWorkoutPlans:
          recommendedWorkoutPlans ?? this.recommendedWorkoutPlans,
      stateStatus: stateStatus ?? this.stateStatus,
    );
  }
}
