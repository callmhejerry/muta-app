import 'package:muta_app/features/subscription/entities/subscription_category_entity.dart';
import 'package:muta_app/features/subscription/entities/subscription_plan_entity.dart';

class SubscriptionCategory {
  final String duration;
  final num price;
  final String paystackSubscriptionId;
  final String id;
  final List<String> features;

  SubscriptionCategory({
    required this.duration,
    required this.features,
    required this.id,
    required this.paystackSubscriptionId,
    required this.price,
  });

  factory SubscriptionCategory.fromJson(Map<String, dynamic> json) {
    return SubscriptionCategory(
      duration: json['duration'],
      features: List<String>.from(json['features']),
      id: json['_id'],
      paystackSubscriptionId: json['paystackSubscriptionId'],
      price: json['price'],
    );
  }

  SubscriptionCategoryEntity toEntity() {
    return SubscriptionCategoryEntity(
      amount: price.toDouble(),
      id: id,
      paystackSubscriptionCode: paystackSubscriptionId,
      durationType: switch (duration.toLowerCase()) {
        "monthly" => SubscriptionCategoryDurationType.monthly,
        'yearly' => SubscriptionCategoryDurationType.annual,
        "annual" => SubscriptionCategoryDurationType.annual,
        _ => SubscriptionCategoryDurationType.monthly,
      },
    );
  }

  static List<SubscriptionCategory> fromList(List subscription) {
    return subscription.map((s) => SubscriptionCategory.fromJson(s)).toList();
  }
}

class SubscriptionResponseModel {
  final String id;
  final String name;
  final String description;
  final List<String> features;
  final bool isActive;
  final List<SubscriptionCategory> categories;

  SubscriptionResponseModel({
    required this.id,
    required this.name,
    required this.description,
    required this.features,
    required this.categories,
    required this.isActive,
  });

  factory SubscriptionResponseModel.fromJson(Map<String, dynamic> json) {
    return SubscriptionResponseModel(
      id: json['_id'],
      categories: SubscriptionCategory.fromList(json['categories']),
      name: json['name'],
      description: json['description'],
      features:
          json['features'] == null ? [] : List<String>.from(json['features']),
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
      id: id,
      title: name,
      type: SubscriptionPlanType.premium,
      categories: categories.map((e) => e.toEntity()).toList(),
    );
  }
}
