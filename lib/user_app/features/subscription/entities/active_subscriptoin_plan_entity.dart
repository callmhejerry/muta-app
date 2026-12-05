import 'subscription_category_entity.dart';
import 'subscription_plan_entity.dart';

enum SubcriptionStatus { active, cancelled, atttention }

class ActiveSubscriptoinPlanEntity {
  final DateTime endDate;
  final SubscriptionPlanEntity subscriptionPlanEntity;
  final DateTime startDate;
  final SubcriptionStatus status;
  final SubscriptionCategoryEntity category;

  /// Auto-renew has been turned off; Premium stays until [endDate] (#6).
  final bool cancelAtPeriodEnd;
  final bool isGift;

  /// A gift redeemed while already Premium starts on this date (#13).
  final DateTime? scheduledGiftStart;

  bool get isCancelled =>
      cancelAtPeriodEnd || status == SubcriptionStatus.cancelled;

  ActiveSubscriptoinPlanEntity({
    required this.startDate,
    required this.subscriptionPlanEntity,
    required this.status,
    required this.endDate,
    required this.category,
    this.cancelAtPeriodEnd = false,
    this.isGift = false,
    this.scheduledGiftStart,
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
      cancelAtPeriodEnd: json['cancelAtPeriodEnd'] == true,
      isGift: json['isGift'] == true,
      scheduledGiftStart: DateTime.tryParse(json['scheduledGiftStart'] ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'subscriptionPlanEntity': subscriptionPlanEntity.toJson(),
      'startDate': startDate.toIso8601String(),
      'endDate': endDate.toIso8601String(),
      'status': status.name,
      'category': category.toJson(),
      'cancelAtPeriodEnd': cancelAtPeriodEnd,
      'isGift': isGift,
      'scheduledGiftStart': scheduledGiftStart?.toIso8601String(),
    };
  }
}
