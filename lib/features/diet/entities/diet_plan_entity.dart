import 'package:muta_app/features/diet/entities/daily_meal_breakdown_entity.dart';
import 'package:muta_app/features/diet/entities/diet_category_entity.dart';

class DietPlanEntity {
  final String id;
  final String planTitle;
  final String planDescription;
  final num calories;
  final int rating;
  final int users;
  final String? image;
  final List<String> tags;
  final DietCategoryEntity category;
  final int days;

  final List<DailyMealBreakdownEntity> organizedMealPlans;

  const DietPlanEntity({
    required this.id,
    required this.calories,
    required this.category,
    required this.image,
    required this.planDescription,
    required this.planTitle,
    required this.rating,
    required this.tags,
    required this.users,
    required this.days,
    required this.organizedMealPlans,
  });

  static DietPlanEntity sample = DietPlanEntity(
    days: 30,
    calories: 200,
    category: DietCategoryEntity(title: "Weight gain", id: "12345"),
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

  static List<DietPlanEntity> sampleLists = List.generate(
    12,
    (index) => DietPlanEntity.sample,
  );

  factory DietPlanEntity.fromJson(Map<String, dynamic> json) {
    return DietPlanEntity(
      id: json['id'] as String,
      planTitle: json['planTitle'] as String,
      planDescription: json['planDescription'] as String,
      calories: json['calories'] as num,
      rating: json['rating'] as int,
      users: json['users'] as int,
      image: json['image'] as String?,
      tags: (json['tags'] as List<dynamic>).map((e) => e as String).toList(),
      category: DietCategoryEntity(
        title: json['category']['title'] as String,
        id: json['category']['id'] as String,
      ),
      days: json['days'] as int,
      organizedMealPlans:
          (json['organizedMealPlans'] as List<dynamic>)
              .map(
                (e) => DailyMealBreakdownEntity.fromJson(
                  e as Map<String, dynamic>,
                ),
              )
              .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'planTitle': planTitle,
      'planDescription': planDescription,
      'calories': calories,
      'rating': rating,
      'users': users,
      'image': image,
      'tags': tags,
      'category': {'title': category.title, 'id': category.id},
      'days': days,
      'organizedMealPlans': organizedMealPlans.map((e) => e.toJson()).toList(),
    };
  }
}
