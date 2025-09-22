import 'package:muta_app/features/subscription/entities/subscription_category_entity.dart';
import 'package:muta_app/features/subscription/entities/subscription_plan_entity.dart';

class SubscriptionResponseModel {
  final String id;
  final String name;
  final String description;
  final double price;
  final List<String> features;
  final String duration; // e.g., "1 month", "1 year"
  final bool isActive;

  SubscriptionResponseModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.features,
    required this.duration,
    required this.isActive,
  });

  factory SubscriptionResponseModel.fromJson(Map<String, dynamic> json) {
    return SubscriptionResponseModel(
      id: json['_id'],
      name: json['name'],
      description: json['description'],
      price: (json['price'] as num).toDouble(),
      features: List<String>.from(json['features']),
      duration: json['duration'],
      isActive: json['isActive'],
    );
  }

  static List<SubscriptionResponseModel> fromJsonList(List<dynamic> jsonList) {
    return jsonList
        .map((json) => SubscriptionResponseModel.fromJson(json))
        .toList();
  }

  SubscriptionPlanEntity toSubscriptionPlanEntity() {
    return SubscriptionPlanEntity(
      description: description,
      features: features,
      title: name,
      type: SubscriptionPlanType.premium,
      categories: [
        SubscriptionCategoryEntity(
          amount: price,
          benefits: features,
          durationType: SubscriptionCategoryDurationType.monthly,
        ),
      ],
    );
  }
}
