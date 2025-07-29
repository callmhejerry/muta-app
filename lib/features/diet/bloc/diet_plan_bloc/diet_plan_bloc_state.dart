import 'package:muta_app/features/diet/entities/daily_meal_breakdown_entity.dart';
import 'package:muta_app/features/diet/entities/diet_plan_entity.dart';

enum DietPlanStatus { notStarted, started, completed }

class WeeklyBreakDown {
  final List<DailyMealBreakdownEntity> mealPlans;
  final int weekNumber;

  WeeklyBreakDown({required this.mealPlans, required this.weekNumber});
}

sealed class DietPlanBlocState {
  final DietPlanEntity dietPlanEntity;
  final DietPlanStatus status;
  final List<WeeklyBreakDown> mealPlans;
  final int currentWeekIndex;
  const DietPlanBlocState({
    required this.dietPlanEntity,
    required this.status,
    required this.currentWeekIndex,
    required this.mealPlans,
  });
}

class DietPlanBlocInitialState extends DietPlanBlocState {
  DietPlanBlocInitialState({
    required super.dietPlanEntity,
    required super.status,
    required super.currentWeekIndex,
    required super.mealPlans,
  });
}

class DietPlanBlocWithMealPlanState extends DietPlanBlocState {
  DietPlanBlocWithMealPlanState({
    required super.dietPlanEntity,
    required super.mealPlans,
    required super.currentWeekIndex,
    required super.status,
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
  DietPlanBlocLoadingState({
    required super.dietPlanEntity,
    required super.status,
    required super.currentWeekIndex,
    required super.mealPlans,
  });
}

class DietPlanBlocStartingPlanState extends DietPlanBlocState {
  DietPlanBlocStartingPlanState({
    required super.dietPlanEntity,
    required super.status,
    required super.currentWeekIndex,
    required super.mealPlans,
  });
}

class DietPlanBlocFailedState extends DietPlanBlocState {
  final dynamic error;
  final String errorMessage;

  DietPlanBlocFailedState({
    required this.error,
    required this.errorMessage,
    required super.dietPlanEntity,
    required super.status,
    required super.currentWeekIndex,
    required super.mealPlans,
  });
}
