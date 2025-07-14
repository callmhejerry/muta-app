import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/features/diet/entities/diet_plan_entity.dart';

class DietCategoryBlocState {
  final StateStatus status;
  final List<DietPlanEntity> dietPlans;
  final String? errorMessage;
  final dynamic error;
  final bool hasMore;

  DietCategoryBlocState({
    required this.dietPlans,
    required this.error,
    required this.errorMessage,
    required this.status,
    required this.hasMore,
  });

  DietCategoryBlocState copyWith({
    StateStatus? status,
    List<DietPlanEntity>? dietPlans,
    String? errorMessage,
    bool? hasMore,
    dynamic error,
  }) {
    return DietCategoryBlocState(
      hasMore: hasMore ?? this.hasMore,
      dietPlans: dietPlans ?? this.dietPlans,
      error: error,
      errorMessage: errorMessage ?? this.errorMessage,
      status: status ?? this.status,
    );
  }
}
