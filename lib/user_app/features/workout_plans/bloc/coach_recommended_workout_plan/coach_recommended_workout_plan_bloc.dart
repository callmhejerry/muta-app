import 'package:bloc/bloc.dart';
import 'package:muta_app/user_app/features/workout_plans/domain/repositories/i_workout_plan_repository.dart';

import 'coach_recommended_workoutplan_bloc_state.dart';

class CoachRecommendedWorkoutPlanBloc
    extends Cubit<CoachRecommendedWorkoutplanBlocState> {
  final IWorkoutPlanRepository workoutPlanRepository;

  CoachRecommendedWorkoutPlanBloc({required this.workoutPlanRepository})
    : super(
        CoachRecommendedWorkoutplanBlocState(
          errorMessage: null,
          recommendedWorkouts: [],
          stateStatus: .initial,
        ),
      );

  void getCoachRecommenededWorkoutplans({required String coachId}) async {
    if (state.stateStatus == .loading) return;

    try {
      emit(state.copyWith(stateStatus: .loading));
      final workoutPlans = await workoutPlanRepository
          .getCoachRecommendedWorkoutplan(coachId: coachId);
      emit(
        state.copyWith(
          recommendedWorkouts: workoutPlans,
          stateStatus: workoutPlans.isEmpty ? .empty : .success,
        ),
      );
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString(), stateStatus: .error));
    }
  }
}
