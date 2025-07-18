import 'package:muta_app/features/diet/entities/daily_meal_breakdown_entity.dart';
import 'package:muta_app/features/diet/entities/diet_plan_entity.dart';

enum DietPlanStatus { notStarted, started, completed }

class WeeklyBreakDown {
  final List<List<DailyMealBreakdownEntity>> mealPlans;
  final int weekNumber;

  WeeklyBreakDown({required this.mealPlans, required this.weekNumber});
}

sealed class DietPlanBlocState {
  final DietPlanEntity dietPlanEntity;
  const DietPlanBlocState({required this.dietPlanEntity});
}

class DietPlanBlocInitialState extends DietPlanBlocState {
  DietPlanBlocInitialState({required super.dietPlanEntity});
}

class DietPlanBlocWithMealPlanState extends DietPlanBlocState {
  List<WeeklyBreakDown> mealPlans;
  final DietPlanStatus status;
  final int currentWeekIndex;

  DietPlanBlocWithMealPlanState({
    required super.dietPlanEntity,
    required this.mealPlans,
    required this.status,
    required this.currentWeekIndex,
  });

  DietPlanBlocWithMealPlanState copyWith({
    List<WeeklyBreakDown>? mealPlans,
    DietPlanStatus? status,
    int? currentWeekIndex,
  }) {
    return DietPlanBlocWithMealPlanState(
      dietPlanEntity: dietPlanEntity,
      mealPlans: mealPlans ?? this.mealPlans,
      status: status ?? this.status,
      currentWeekIndex: currentWeekIndex ?? this.currentWeekIndex,
    );
  }
}

class DietPlanBlocLoadingState extends DietPlanBlocState {
  DietPlanBlocLoadingState({required super.dietPlanEntity});
}
