import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/user_app/features/diet/domain/entities/diet_plan_entity.dart';

class RecommendedDietBlocState {
  final List<DietPlanEntity> recommendedDietPlans;
  final StateStatus stateStatus;

  RecommendedDietBlocState({
    required this.recommendedDietPlans,
    required this.stateStatus,
  });

  RecommendedDietBlocState copyWith({
    StateStatus? stateStatus,
    List<DietPlanEntity>? recommendedDietPlans,
  }) {
    return RecommendedDietBlocState(
      recommendedDietPlans: recommendedDietPlans ?? this.recommendedDietPlans,
      stateStatus: stateStatus ?? this.stateStatus,
    );
  }
}
