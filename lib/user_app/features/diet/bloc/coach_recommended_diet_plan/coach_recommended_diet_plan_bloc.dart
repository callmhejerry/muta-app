import 'package:bloc/bloc.dart';
import 'package:muta_app/user_app/features/diet/domain/repositories/i_diet_repository.dart';

import 'coach_recommended_dietplan_bloc_state.dart';

class CoachRecommendedDietPlanBloc
    extends Cubit<CoachRecommendedDietPlanBlocState> {
  final IDietRepository dietPlanRepository;

  CoachRecommendedDietPlanBloc({required this.dietPlanRepository})
    : super(
        CoachRecommendedDietPlanBlocState(
          errorMessage: null,
          recommendedDiets: [],
          stateStatus: .initial,
        ),
      );

  void getCoachRecommenededDietplans({required String coachId}) async {
    if (state.stateStatus == .loading) return;

    try {
      emit(state.copyWith(stateStatus: .loading));
      final workoutPlans = await dietPlanRepository.getCoachRecommendedDietPlan(
        coachId: coachId,
      );
      emit(
        state.copyWith(
          recommendedDiets: workoutPlans,
          stateStatus: workoutPlans.isEmpty ? .empty : .success,
        ),
      );
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString(), stateStatus: .error));
    }
  }
}
