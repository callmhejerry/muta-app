import '../../entities/active_subscriptoin_plan_entity.dart';
import '../../entities/subscription_category_entity.dart';
import '../../entities/subscription_plan_entity.dart';

class ActiveSubcriptionResponseModel {
  final String id;
  final String user;
  final Plan plan;
  final Category categoryId;
  final String status;
  final DateTime startDate;
  final String? paystackSubscriptionId;
  final String? subscriptionCode;
  final String? paystackAuthorizationToken;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final bool isGift;
  final DateTime currentPeriodEnd;
  final DateTime? nextPaymentDate;
  final bool cancelAtPeriodEnd;
  final DateTime? scheduledGiftStart;

  ActiveSubcriptionResponseModel({
    required this.id,
    required this.user,
    required this.plan,
    required this.categoryId,
    required this.status,
    required this.startDate,
    required this.paystackSubscriptionId,
    required this.subscriptionCode,
    required this.paystackAuthorizationToken,
    required this.createdAt,
    required this.updatedAt,
    required this.isGift,
    required this.currentPeriodEnd,
    required this.nextPaymentDate,
    this.cancelAtPeriodEnd = false,
    this.scheduledGiftStart,
  });

  factory ActiveSubcriptionResponseModel.fromJson(Map<String, dynamic> json) {
    return ActiveSubcriptionResponseModel(
      id: json['_id']?.toString() ?? '',
      user: json['user']?.toString() ?? '',
      plan: Plan.fromJson(
        json['planId'] is Map ? Map<String, dynamic>.from(json['planId']) : {},
      ),
      categoryId: Category.fromJson(
        json['categoryId'] is Map
            ? Map<String, dynamic>.from(json['categoryId'])
            : {},
      ),
      currentPeriodEnd:
          DateTime.tryParse(
            json['accessUntil'] ?? json['currentPeriodEnd'] ?? '',
          ) ??
          DateTime.now(),
      status: json['status']?.toString() ?? 'active',
      nextPaymentDate: json['nextPaymentDate'] != null
          ? DateTime.tryParse(json['nextPaymentDate'].toString())
          : null,
      startDate:
          DateTime.tryParse(json['startDate']?.toString() ?? '') ??
          DateTime.now(),
      paystackSubscriptionId: json['paystackSubscriptionId'],
      subscriptionCode: json['subscriptionCode'],
      paystackAuthorizationToken: json['paystackAuthorizationToken'],
      createdAt: DateTime.tryParse(json['createdAt']?.toString() ?? ''),
      updatedAt: DateTime.tryParse(json['updatedAt']?.toString() ?? ''),
      isGift: json['isGift'] ?? false,
      cancelAtPeriodEnd: json['cancelAtPeriodEnd'] == true,
      scheduledGiftStart: json['scheduledGift'] is Map
          ? DateTime.tryParse(json['scheduledGift']['startDate'] ?? '')
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'user': user,
      'planId': plan.toJson(),
      'categoryId': categoryId,
      'status': status,
      'startDate': startDate.toIso8601String(),
      'paystackSubscriptionId': paystackSubscriptionId,
      'subscriptionCode': subscriptionCode,
      'paystackAuthorizationToken': paystackAuthorizationToken,
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }

  ActiveSubscriptoinPlanEntity toSubscriptionEntity() {
    return ActiveSubscriptoinPlanEntity(
      startDate: startDate,
      endDate: currentPeriodEnd,
      category: categoryId.toCategoryEntity(),
      subscriptionPlanEntity: plan.toEntity(),
      cancelAtPeriodEnd: cancelAtPeriodEnd,
      isGift: isGift,
      scheduledGiftStart: scheduledGiftStart,
      status: switch (status) {
        "active" => SubcriptionStatus.active,
        "attention" => SubcriptionStatus.atttention,
        "cancelled" => SubcriptionStatus.cancelled,
        // the API only returns subscriptions that currently give access
        _ => SubcriptionStatus.active,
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
      id: json['_id']?.toString() ?? '',
      name: json['name']?.toString() ?? 'Premium',
      description: json['description']?.toString() ?? '',
      categories: ((json['categories'] as List?) ?? [])
          .whereType<Map>()
          .map((e) => Category.fromJson(Map<String, dynamic>.from(e)))
          .toList(),
      isActive: json['isActive'] != false,
      features: List<String>.from(json['features'] ?? const []),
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
      id: json['_id']?.toString() ?? '',
      duration: json['duration']?.toString() ?? 'monthly',
      price: (json['price'] as num?)?.toInt() ?? 0,
      paystackSubscriptionId: json['paystackSubscriptionId']?.toString() ?? '',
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
