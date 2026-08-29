import 'subscription_category_entity.dart';
import 'subscription_plan_entity.dart';

enum SubcriptionStatus { active, cancelled, atttention }

class ActiveSubscriptoinPlanEntity {
  final DateTime endDate;
  final SubscriptionPlanEntity subscriptionPlanEntity;
  final DateTime startDate;
  final SubcriptionStatus status;
  final SubscriptionCategoryEntity category;

  ActiveSubscriptoinPlanEntity({
    required this.startDate,
    required this.subscriptionPlanEntity,
    required this.status,
    required this.endDate,
    required this.category,
  });

  factory ActiveSubscriptoinPlanEntity.fromJson(Map<String, dynamic> json) {
    return ActiveSubscriptoinPlanEntity(
      endDate: DateTime.tryParse(json['endDate'] ?? '') ?? DateTime.now(),
      startDate: DateTime.tryParse(json['startDate'] ?? '') ?? DateTime.now(),
      subscriptionPlanEntity: SubscriptionPlanEntity.fromJson(
        json['subscriptionPlanEntity'],
      ),
      status: SubcriptionStatus.values.byName(json['status']),
      category: SubscriptionCategoryEntity.fromJson(json['category']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'subscriptionPlanEntity': subscriptionPlanEntity.toJson(),
      'startDate': startDate.toIso8601String(),
      'endDate': endDate.toIso8601String(),
      'status': status.name,
      'category': category.toJson(),
    };
  }
}
