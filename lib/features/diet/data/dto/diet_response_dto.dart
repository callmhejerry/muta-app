import 'package:muta_app/features/diet/entities/diet_plan_entity.dart';

class DietResponseDto {
  final String id;
  final String title;
  final String description;
  final DietImageDataDto image;
  final DietCategoryDto category;
  final int calories;
  final List<String> tags;
  final int duration;
  final List<DailyMealBreakdownDto> dailyMealBreakdown;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int v;

  DietResponseDto({
    required this.id,
    required this.title,
    required this.description,
    required this.image,
    required this.category,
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
      id: json['_id'],
      title: json['title'],
      description: json['description'],
      image: DietImageDataDto.fromJson(json['image']),
      category: DietCategoryDto.fromJson(json['category']),
      calories: json['calories'],
      tags: List<String>.from(json['tags']),
      duration: json['duration'],
      dailyMealBreakdown:
          (json['dailyMealBreakdown'] as List)
              .map((e) => DailyMealBreakdownDto.fromJson(e))
              .toList(),
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      v: json['__v'],
    );
  }

  static List<DietResponseDto> toList(List json) {
    return json.map((diet) => DietResponseDto.fromJson(diet)).toList();
  }

  DietPlanEntity toDietPlanEntity() {
    return DietPlanEntity(
      id: id,
      calories: calories,
      category: category.title,
      image: image.imageUrl,
      planDescription: description,
      planTitle: title,
      rating: 2500,
      tags: tags,
      users: 12440,
    );
  }
}

class DietImageDataDto {
  final String imageUrl;
  final String publicId;

  DietImageDataDto({required this.imageUrl, required this.publicId});

  factory DietImageDataDto.fromJson(Map<String, dynamic> json) {
    return DietImageDataDto(
      imageUrl: json['imageUrl'],
      publicId: json['publicId'],
    );
  }
}

class DietCategoryDto {
  final String id;
  final String title;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int v;

  DietCategoryDto({
    required this.id,
    required this.title,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });

  factory DietCategoryDto.fromJson(Map<String, dynamic> json) {
    return DietCategoryDto(
      id: json['_id'],
      title: json['title'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      v: json['__v'],
    );
  }
}

class DailyMealBreakdownDto {
  final String id;
  final String breakfastTitle;
  final int crabs;
  final int protein;
  final int fats;
  final int calories;
  final String recommendedTime;
  final String missedBy;

  DailyMealBreakdownDto({
    required this.id,
    required this.breakfastTitle,
    required this.crabs,
    required this.protein,
    required this.fats,
    required this.calories,
    required this.recommendedTime,
    required this.missedBy,
  });

  factory DailyMealBreakdownDto.fromJson(Map<String, dynamic> json) {
    return DailyMealBreakdownDto(
      id: json['_id'],
      breakfastTitle: json['breakfastTitle'],
      crabs: json['crabs'],
      protein: json['protein'],
      fats: json['fats'],
      calories: json['calories'],
      recommendedTime: json['recommendedTime'],
      missedBy: json['missedBy'],
    );
  }
}
