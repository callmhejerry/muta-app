import 'package:muta_app/features/diet/entities/daily_meal_breakdown_entity.dart';
import 'package:muta_app/features/diet/entities/diet_plan_entity.dart';

class DietResponseDto {
  final ImageDto image;
  final String status;
  final String recommended;
  final String id;
  final String title;
  final String description;
  final String? category;
  final int calories;
  final List<String> tags;
  final int duration;
  final List<DailyMealBreakdownDto> dailyMealBreakdown;
  final String createdAt;
  final String updatedAt;
  final int v;

  DietResponseDto({
    required this.image,
    required this.status,
    required this.recommended,
    required this.id,
    required this.title,
    required this.description,
    this.category,
    required this.calories,
    required this.tags,
    required this.duration,
    required this.dailyMealBreakdown,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });

  factory DietResponseDto.fromJson(Map<String, dynamic> json) {
    return DietResponseDto(
      image: ImageDto.fromJson(json['image']),
      status: json['status'] as String,
      recommended: json['recommended'] as String,
      id: json['_id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      category: json['category'] as String?,
      calories: json['calories'] as int,
      tags: List<String>.from(json['tags']),
      duration: json['duration'] as int,
      dailyMealBreakdown:
          (json['dailyMealBreakdown'] as List)
              .map(
                (e) =>
                    DailyMealBreakdownDto.fromJson(e as Map<String, dynamic>),
              )
              .toList(),
      createdAt: json['createdAt'] as String,
      updatedAt: json['updatedAt'] as String,
      v: json['__v'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'image': image.toJson(),
      'status': status,
      'recommended': recommended,
      '_id': id,
      'title': title,
      'description': description,
      'category': category,
      'calories': calories,
      'tags': tags,
      'duration': duration,
      'dailyMealBreakdown': dailyMealBreakdown.map((e) => e.toJson()).toList(),
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      '__v': v,
    };
  }

  static List<DietResponseDto> toList(List diets) {
    return diets.map((diet) => DietResponseDto.fromJson(diet)).toList();
  }

  DietPlanEntity toDietEntity() {
    return DietPlanEntity(
      organizedMealPlans: List.generate(30, (index) {
        return List.generate(4, (index) => DailyMealBreakdownEntity.sample);
      }),
      id: id,
      calories: calories,
      category: category ?? "nill",
      image: image.imageUrl,
      planDescription: description,
      planTitle: title,
      rating: 1200, // todo: dont forget this
      tags: tags,
      users: 1200, // todo: dont forget this
      days: duration,
      mealPlans:
          dailyMealBreakdown
              .map((meal) => meal.toDailyMealBreakdown())
              .toList(),
    );
  }
}

class ImageDto {
  final String imageUrl;
  final String publicId;

  ImageDto({required this.imageUrl, required this.publicId});

  factory ImageDto.fromJson(Map<String, dynamic> json) {
    return ImageDto(
      imageUrl: json['imageUrl'] as String,
      publicId: json['publicId'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {'imageUrl': imageUrl, 'publicId': publicId};
  }
}

class DailyMealBreakdownDto {
  final String breakfastTitle;
  final int crabs;
  final int protein;
  final int fats;
  final int calories;
  final String recommendedTime;
  final String missedBy;
  final String id;

  DailyMealBreakdownDto({
    required this.breakfastTitle,
    required this.crabs,
    required this.protein,
    required this.fats,
    required this.calories,
    required this.recommendedTime,
    required this.missedBy,
    required this.id,
  });

  factory DailyMealBreakdownDto.fromJson(Map<String, dynamic> json) {
    return DailyMealBreakdownDto(
      breakfastTitle: json['breakfastTitle'] as String,
      crabs: json['crabs'] as int,
      protein: json['protein'] as int,
      fats: json['fats'] as int,
      calories: json['calories'] as int,
      recommendedTime: json['recommendedTime'] as String,
      missedBy: json['missedBy'] as String,
      id: json['_id'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'breakfastTitle': breakfastTitle,
      'crabs': crabs,
      'protein': protein,
      'fats': fats,
      'calories': calories,
      'recommendedTime': recommendedTime,
      'missedBy': missedBy,
      '_id': id,
    };
  }

  DailyMealBreakdownEntity toDailyMealBreakdown() {
    return DailyMealBreakdownEntity(
      calories: calories,
      carbs: crabs,
      id: id,
      fats: fats,
      mealType: MealType.breakfast, // todo: dont forget this
      missedBy: DateTime.tryParse(missedBy) ?? DateTime.now(),
      protein: protein,
      recommendedTime: DateTime.tryParse(recommendedTime) ?? DateTime.now(),
      title: breakfastTitle, // todo? this might change
      status: MealPlanStatus.none, // todo: dont forget this
    );
  }
}
