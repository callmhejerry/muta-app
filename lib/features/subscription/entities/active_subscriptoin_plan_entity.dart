import 'package:muta_app/features/subscription/entities/subscription_category_entity.dart';
import 'package:muta_app/features/subscription/entities/subscription_plan_entity.dart';

enum SubcriptionStatus { active, cancelled, atttention }

class ActiveSubscriptoinPlanEntity {
  final SubscriptionPlanEntity subscriptionPlanEntity;
  final DateTime startDate;
  final DateTime? endDate;
  final SubcriptionStatus status;
  final SubscriptionCategoryEntity category;

  ActiveSubscriptoinPlanEntity({
    required this.endDate,
    required this.startDate,
    required this.subscriptionPlanEntity,
    required this.status,
    required this.category,
  });

  factory ActiveSubscriptoinPlanEntity.fromJson(Map<String, dynamic> json) {
    return ActiveSubscriptoinPlanEntity(
      endDate: DateTime.tryParse(json['endDate'] ?? ''),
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
      'endDate': endDate?.toIso8601String(),
      'status': status.name,
      'category': category.toJson(),
    };
  }
}
