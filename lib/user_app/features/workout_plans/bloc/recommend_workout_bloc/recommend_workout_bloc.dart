import 'package:bloc/bloc.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/user_app/features/workout_plans/domain/repositories/i_workout_plan_repository.dart';

import 'recommend_workout_bloc_state.dart';

class RecommendWorkoutBloc extends Cubit<RecommendWorkoutBlocState> {
  final IWorkoutPlanRepository workoutPlanRepository;
  RecommendWorkoutBloc({required this.workoutPlanRepository})
    : super(
        RecommendWorkoutBlocState(
          errorMessage: null,
          stateStatus: .initial,
          userId: null,
          workoutId: null,
        ),
      );

  void setWorkoutId(String workoutId) {
    emit(state.copyWith(workoutId: workoutId, userId: state.userId));
  }

  void setUserId(String userId) {
    emit(state.copyWith(workoutId: state.workoutId, userId: userId));
  }

  void recommendWorkoutPlan() async {
    if (state.userId == null) return;
    if (state.workoutId == null) return;
    if (state.stateStatus == .loading) return;

    final userId = state.userId;
    final workoutId = state.workoutId;
    try {
      emit(
        state.copyWith(
          stateStatus: .loading,
          userId: userId,
          workoutId: workoutId,
        ),
      );
      await workoutPlanRepository.recommendWorkoutPlanForUser(
        userId: userId!,
        workoutPlanId: workoutId!,
      );
      emit(state.copyWith(stateStatus: .initial, workoutId: null));
      showSuccessMessage("Workout plan recommended successfully");
    } catch (e, s) {
      showErrorMessage(e.toString(), stackTrace: s, error: e);
      emit(
        state.copyWith(
          stateStatus: .empty,
          workoutId: workoutId,
          userId: userId,
        ),
      );
    }
  }
}
