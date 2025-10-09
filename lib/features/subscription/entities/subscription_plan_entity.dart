import 'package:muta_app/features/subscription/entities/subscription_category_entity.dart';

enum SubscriptionPlanType { premium }

class SubscriptionPlanEntity {
  final SubscriptionPlanType type;
  final String id;
  final String title;
  final String description;
  final List<String> features;
  final List<SubscriptionCategoryEntity> categories;

  SubscriptionPlanEntity({
    required this.description,
    required this.features,
    required this.title,
    required this.id,
    required this.type,
    required this.categories,
  });

  factory SubscriptionPlanEntity.fromJson(Map<String, dynamic> json) {
    return SubscriptionPlanEntity(
      id: json['id'],
      categories:
          (json['categories'] as List)
              .map((c) => SubscriptionCategoryEntity.fromJson(c))
              .toList(),
      description: json['description'],
      features: json['features'],
      title: json['title'],
      type: SubscriptionPlanType.premium,
    );
  }

  static SubscriptionPlanEntity sample = SubscriptionPlanEntity(
    categories: [
      SubscriptionCategoryEntity.annualSample,
      SubscriptionCategoryEntity.monthSample,
    ],
    id: '',
    description:
        "Get serious with 1-on-1 coaching, advanced plans, and deeper insights.",
    features: [
      'Get access to certified fitness coaches who guide your journey.',
      'Search and filter coaches by goal, style, and experience.',
      'Ask questions, get motivation, and stay accountable via chat.',
      'Schedule calls with your coach for real-time support and feedback.',
      'Get deeper insights with expanded tracking and visual charts.',
    ],
    title: "Unlock Premium Coaching & Features",
    type: SubscriptionPlanType.premium,
  );

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'type': type.name,
      'features': features,
      'description': description,
      'categories': categories.map((c) => c.toJson()).toList(),
    };
  }
}
