import 'package:muta_app/features/subscription/entities/subscription_plan_entity.dart';

class ActiveSubscriptoinPlanEntity {
  final SubscriptionPlanEntity subscriptionPlanEntity;
  final DateTime startDate;
  final DateTime? endDate;

  ActiveSubscriptoinPlanEntity({
    required this.endDate,
    required this.startDate,
    required this.subscriptionPlanEntity,
  });
}
