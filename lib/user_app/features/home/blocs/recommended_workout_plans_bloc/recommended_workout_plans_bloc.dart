import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/user_app/features/home/blocs/recommended_workout_plans_bloc/recommended_workout_plan_bloc_state.dart';
import 'package:muta_app/user_app/features/workout_plans/domain/repositories/i_workout_plan_repository.dart';

class RecommendedWorkoutPlansBloc
    extends Cubit<RecommendedWorkoutPlanBlocState> {
  final IWorkoutPlanRepository workoutRepository;

  RecommendedWorkoutPlansBloc({required this.workoutRepository})
    : super(
        RecommendedWorkoutPlanBlocState(
          popularWorkoutPlans: [],
          recommendedWorkoutPlans: [],
          stateStatus: StateStatus.initial,
        ),
      );

  // Future<void> getWorkoutPlans() async {
  //   if (state.stateStatus == StateStatus.loading) return;
  //   try {
  //     emit(state.copyWith(stateStatus: StateStatus.loading));
  //     final workoutPlans = await Future.wait([
  //       workoutRepository.getRecommendedWorkoutPlans(limit: 4, page: 1),
  //       workoutRepository.getPopularWorkoutPlans(limit: 4, page: 1),
  //     ]);

  //     emit(
  //       state.copyWith(
  //         recommendedWorkoutPlans: workoutPlans[0],
  //         popularWorkoutPlans: workoutPlans[1],
  //         stateStatus: StateStatus.success,
  //       ),
  //     );
  //   } catch (e) {
  //     emit(state.copyWith(stateStatus: StateStatus.initial));
  //   }
  // }
}
