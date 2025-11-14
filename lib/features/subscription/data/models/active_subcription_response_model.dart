import 'package:muta_app/features/subscription/entities/active_subscriptoin_plan_entity.dart';
import 'package:muta_app/features/subscription/entities/subscription_category_entity.dart';
import 'package:muta_app/features/subscription/entities/subscription_plan_entity.dart';

class ActiveSubcriptionResponseModel {
  final String id;
  final String user;
  final String coachId;
  final Plan plan;
  final String categoryId;
  final String? reference;
  final String status;
  final DateTime startDate;
  final DateTime expiryDate;
  final String? paystackSubscriptionId;
  final String? subscriptionCode;
  final String? paystackAuthorizationToken;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int v;

  ActiveSubcriptionResponseModel({
    required this.id,
    required this.user,
    required this.coachId,
    required this.plan,
    required this.categoryId,
    required this.reference,
    required this.status,
    required this.startDate,
    required this.expiryDate,
    required this.paystackSubscriptionId,
    required this.subscriptionCode,
    required this.paystackAuthorizationToken,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });

  factory ActiveSubcriptionResponseModel.fromJson(Map<String, dynamic> json) {
    return ActiveSubcriptionResponseModel(
      id: json['_id'],
      user: json['user'],
      coachId: json['coachId'],
      plan: Plan.fromJson(json['planId']),
      categoryId: json['categoryId'],
      reference: json['reference'],
      status: json['status'],
      startDate: DateTime.parse(json['startDate']),
      expiryDate: DateTime.parse(json['expiryDate']),
      paystackSubscriptionId: json['paystackSubscriptionId'],
      subscriptionCode: json['subscriptionCode'],
      paystackAuthorizationToken: json['paystackAuthorizationToken'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      v: json['__v'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'user': user,
      'coachId': coachId,
      'planId': plan.toJson(),
      'categoryId': categoryId,
      'reference': reference,
      'status': status,
      'startDate': startDate.toIso8601String(),
      'expiryDate': expiryDate.toIso8601String(),
      'paystackSubscriptionId': paystackSubscriptionId,
      'subscriptionCode': subscriptionCode,
      'paystackAuthorizationToken': paystackAuthorizationToken,
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
      '__v': v,
    };
  }

  ActiveSubscriptoinPlanEntity toSubscriptionEntity() {
    final duration = plan.categories.firstWhere((cate) {
      return cate.id == categoryId;
    });

    return ActiveSubscriptoinPlanEntity(
      endDate: expiryDate,
      startDate: startDate,
      category: duration.toCategoryEntity(),
      subscriptionPlanEntity: plan.toEntity(),
      status: switch (status) {
        "active" => SubcriptionStatus.active,
        "attention" => SubcriptionStatus.atttention,
        "cancelled" => SubcriptionStatus.cancelled,
        _ => SubcriptionStatus.cancelled,
      },
    );
  }
}

class Plan {
  final String id;
  final String name;
  final String description;
  final List<Category> categories;
  final bool isActive;
  final List<String> features;

  Plan({
    required this.id,
    required this.name,
    required this.description,
    required this.categories,
    required this.isActive,
    required this.features,
  });

  factory Plan.fromJson(Map<String, dynamic> json) {
    return Plan(
      id: json['_id'],
      name: json['name'],
      description: json['description'],
      categories:
          (json['categories'] as List)
              .map((e) => Category.fromJson(e))
              .toList(),
      isActive: json['isActive'],
      features: List<String>.from(json['features']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'description': description,
      'categories': categories.map((e) => e.toJson()).toList(),
      'isActive': isActive,
      'features': features,
    };
  }

  SubscriptionPlanEntity toEntity() {
    return SubscriptionPlanEntity(
      description: description,
      features: features,
      title: name,
      id: id,
      type: SubscriptionPlanType.premium,
      categories: categories.map((c) => c.toCategoryEntity()).toList(),
    );
  }
}

class Category {
  final String id;
  final String duration;
  final int price;
  final String paystackSubscriptionId;

  Category({
    required this.id,
    required this.duration,
    required this.price,
    required this.paystackSubscriptionId,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['_id'],
      duration: json['duration'],
      price: json['price'],
      paystackSubscriptionId: json['paystackSubscriptionId'],
    );
  }

  SubscriptionCategoryEntity toCategoryEntity() {
    return SubscriptionCategoryEntity(
      amount: price.toDouble(),
      durationType: SubscriptionCategoryDurationType.fromName(duration),
      paystackSubscriptionCode: paystackSubscriptionId,
      id: id,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'duration': duration,
      'price': price,
      'paystackSubscriptionId': paystackSubscriptionId,
    };
  }
}
