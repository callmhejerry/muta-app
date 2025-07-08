import 'package:muta_app/features/diet/entities/daily_meal_breakdown_entity.dart';
import 'package:muta_app/features/diet/entities/diet_plan_entity.dart';

sealed class DietPlanBlocState {
  final DietPlanEntity dietPlanEntity;
  const DietPlanBlocState({required this.dietPlanEntity});
}

class DietPlanBlocInitialState extends DietPlanBlocState {
  DietPlanBlocInitialState({required super.dietPlanEntity});
}

class DietPlanBlocWithMealPlanState extends DietPlanBlocState {
  List<Map<int, List<DailyMealBreakdownEntity>>> mealPlans;

  DietPlanBlocWithMealPlanState({
    required super.dietPlanEntity,
    required this.mealPlans,
  });
}

class DietPlanBlocLoadingState extends DietPlanBlocState {
  DietPlanBlocLoadingState({required super.dietPlanEntity});
}
