import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/user_app/features/diet/domain/entities/diet_plan_entity.dart';

class CoachRecommendedDietPlanBlocState {
  final String? errorMessage;
  final StateStatus stateStatus;
  final List<DietPlanEntity> recommendedDiets;

  CoachRecommendedDietPlanBlocState({
    required this.errorMessage,
    required this.recommendedDiets,
    required this.stateStatus,
  });

  CoachRecommendedDietPlanBlocState copyWith({
    String? errorMessage,
    StateStatus? stateStatus,
    List<DietPlanEntity>? recommendedDiets,
  }) {
    return CoachRecommendedDietPlanBlocState(
      errorMessage: errorMessage ?? this.errorMessage,
      recommendedDiets: recommendedDiets ?? this.recommendedDiets,
      stateStatus: stateStatus ?? this.stateStatus,
    );
  }
}
