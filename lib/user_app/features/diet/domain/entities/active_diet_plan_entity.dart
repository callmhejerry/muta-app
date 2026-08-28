import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:muta_app/user_app/features/diet/domain/entities/daily_meal_breakdown_entity.dart';
import 'package:muta_app/user_app/features/diet/domain/entities/diet_plan_entity.dart';

part 'active_diet_plan_entity.freezed.dart';

@freezed
abstract class ActiveDietPlanEntity with _$ActiveDietPlanEntity {
  const factory ActiveDietPlanEntity({
    required DietPlanEntity dietPlan,
    required String status,
    required List<DailyMealBreakdownEntity> mealPlans,
    required int daysCompleted,
    required DateTime startTime,
    required DateTime endTime,
    required int totalUsers,
    required int totalRating,
  }) = _ActiveDietPlanEntity;
}
