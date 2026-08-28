import 'package:bloc/bloc.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/user_app/features/diet/domain/repositories/i_diet_repository.dart';

import 'recommend_diet_bloc_state.dart';

class RecommendDietPlanBloc extends Cubit<RecommendDietBlocState> {
  final IDietRepository dietPlanRepository;
  RecommendDietPlanBloc({required this.dietPlanRepository})
    : super(
        RecommendDietBlocState(
          errorMessage: null,
          stateStatus: .initial,
          userId: null,
          dietId: null,
        ),
      );

  void setDietId(String dietId) {
    emit(state.copyWith(dietId: dietId, userId: state.userId));
  }

  void setUserId(String userId) {
    emit(state.copyWith(dietId: state.dietId, userId: userId));
  }

  void recommendDietPlan() async {
    if (state.userId == null) return;
    if (state.dietId == null) return;
    if (state.stateStatus == .loading) return;

    final userId = state.userId;
    final dietId = state.dietId;
    try {
      emit(
        state.copyWith(stateStatus: .loading, userId: userId, dietId: dietId),
      );
      await dietPlanRepository.recommendDietPlan(
        userId: userId!,
        dietId: dietId!,
      );
      emit(state.copyWith(stateStatus: .initial, dietId: null));
      showSuccessMessage("Diet plan recommended successfully");
    } catch (e, s) {
      showErrorMessage(e.toString(), stackTrace: s, error: e);
      emit(state.copyWith(stateStatus: .empty, dietId: dietId, userId: userId));
    }
  }
}
