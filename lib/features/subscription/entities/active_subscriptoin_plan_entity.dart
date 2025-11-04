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
}
