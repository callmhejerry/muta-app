import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/user_app/features/diet/domain/repositories/i_diet_repository.dart';
import 'package:muta_app/user_app/features/home/blocs/recommended_diet_bloc/recommended_diet_bloc_state.dart'
    show RecommendedDietBlocState;

class RecommendDietBloc extends Cubit<RecommendedDietBlocState> {
  final IDietRepository dietRepository;

  RecommendDietBloc({required this.dietRepository})
    : super(
        RecommendedDietBlocState(
          recommendedDietPlans: [],
          stateStatus: StateStatus.initial,
        ),
      );

  Future<void> getRecommendedDietPlans() async {
    if (state.stateStatus == StateStatus.loading) return;
    try {
      emit(state.copyWith(stateStatus: StateStatus.loading));
      final recommendedDietPlans = await dietRepository
          .getRecommendedDietPlans();
      emit(
        state.copyWith(
          recommendedDietPlans: recommendedDietPlans,
          stateStatus: StateStatus.success,
        ),
      );
    } catch (e) {
      emit(state.copyWith(stateStatus: StateStatus.initial));
    }
  }
}
