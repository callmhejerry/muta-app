enum SubscriptionPlanType { monthly, yearly }

class SubscriptionPlanEntity {
  final SubscriptionPlanType type;
  final List<String> features;
  final String amount;

  SubscriptionPlanEntity({
    required this.amount,
    required this.features,
    required this.type,
  });
}
