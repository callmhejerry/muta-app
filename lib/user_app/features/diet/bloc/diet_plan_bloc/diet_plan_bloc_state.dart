import 'package:muta_app/user_app/features/diet/domain/entities/daily_meal_breakdown_entity.dart';
import 'package:muta_app/user_app/features/diet/domain/entities/diet_plan_entity.dart';

enum DietPlanStatus { notStarted, started, completed }

class WeeklyBreakDown {
  final List<DailyMealBreakdownEntity> mealPlans;
  final int weekNumber;

  WeeklyBreakDown({required this.mealPlans, required this.weekNumber});

  WeeklyBreakDown copyWith({
    List<DailyMealBreakdownEntity>? mealPlans,
    int? weekNumber,
  }) {
    return WeeklyBreakDown(
      mealPlans: mealPlans ?? this.mealPlans,
      weekNumber: weekNumber ?? this.weekNumber,
    );
  }
}

sealed class DietPlanBlocState {
  final DietPlanEntity dietPlanEntity;
  final DietPlanStatus status;
  final List<WeeklyBreakDown> mealPlans;
  final int currentWeekIndex;
  final int numberOfDaysCompleted;
  const DietPlanBlocState({
    required this.dietPlanEntity,
    required this.status,
    required this.currentWeekIndex,
    required this.numberOfDaysCompleted,
    required this.mealPlans,
  });
}

class DietPlanBlocInitialState extends DietPlanBlocState {
  DietPlanBlocInitialState({
    required super.dietPlanEntity,
    required super.status,
    required super.currentWeekIndex,
    required super.mealPlans,
    required super.numberOfDaysCompleted,
  });
}

class DietPlanBlocWithMealPlanState extends DietPlanBlocState {
  DietPlanBlocWithMealPlanState({
    required super.dietPlanEntity,
    required super.mealPlans,
    required super.currentWeekIndex,
    required super.status,
    required super.numberOfDaysCompleted,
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
      numberOfDaysCompleted: numberOfDaysCompleted,
      currentWeekIndex: currentWeekIndex ?? this.currentWeekIndex,
    );
  }
}

class DietPlanBlocLoadingState extends DietPlanBlocState {
  DietPlanBlocLoadingState({
    required super.dietPlanEntity,
    required super.status,
    required super.currentWeekIndex,
    required super.numberOfDaysCompleted,
    required super.mealPlans,
  });
}

class DietPlanBlocStartingPlanState extends DietPlanBlocState {
  DietPlanBlocStartingPlanState({
    required super.dietPlanEntity,
    required super.status,
    required super.numberOfDaysCompleted,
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
    required super.numberOfDaysCompleted,
    required super.currentWeekIndex,
    required super.mealPlans,
  });
}
