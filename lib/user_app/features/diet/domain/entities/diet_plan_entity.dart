import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:muta_app/user_app/features/diet/domain/entities/daily_meal_breakdown_entity.dart';
import 'package:muta_app/user_app/features/diet/domain/entities/diet_category_entity.dart';

part 'diet_plan_entity.freezed.dart';

@freezed
abstract class DietPlanEntity with _$DietPlanEntity {
  const factory DietPlanEntity({
    required String id,
    required String planTitle,
    required String planDescription,
    required num calories,
    required int rating,
    required int users,
    required String? image,
    required List<String> tags,
    required DietCategoryEntity category,
    required int days,
    required List<DailyMealBreakdownEntity> organizedMealPlans,
  }) = _DietPlanEntity;

  const DietPlanEntity._();

  static DietPlanEntity get sample => DietPlanEntity(
    days: 30,
    calories: 200,
    category: const DietCategoryEntity(title: "Weight gain", id: "12345"),
    id: '12345555',
    image: null,
    planDescription:
        "Fuel your gains with clean, high-protein meals designed to build lean muscle without excess fat. Perfect for strength training and toning goals.",
    planTitle: "Lean Muscle meal plan",
    rating: 20,
    tags: ["weight gain", "fat loss", "health", 'ulcer patient'],
    users: 1000000000,
    organizedMealPlans: List.generate(30, (index) {
      return DailyMealBreakdownEntity.sample;
    }),
  );

  static List<DietPlanEntity> get sampleLists =>
      List.generate(12, (index) => DietPlanEntity.sample);
}
