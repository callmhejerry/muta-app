enum SubscriptionCategoryDurationType {
  monthly,
  annual;

  static SubscriptionCategoryDurationType fromName(String name) {
    if (name == SubscriptionCategoryDurationType.annual.name) {
      return SubscriptionCategoryDurationType.annual;
    }
    return SubscriptionCategoryDurationType.monthly;
  }
}

class SubscriptionCategoryEntity {
  final SubscriptionCategoryDurationType durationType;
  final List<String> benefits;
  final double amount;

  SubscriptionCategoryEntity({
    required this.amount,
    required this.benefits,
    required this.durationType,
  });

  factory SubscriptionCategoryEntity.fromJson(Map<String, dynamic> json) {
    return SubscriptionCategoryEntity(
      amount: json['amount'],
      benefits: json['benefits'],
      durationType: SubscriptionCategoryDurationType.fromName(
        json['durationType'],
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'durationType': durationType.name,
      'benefits': benefits,
      'amount': amount,
    };
  }

  static final annualSample = SubscriptionCategoryEntity(
    amount: 3000,
    benefits: [
      '1-on-1 access to certified coaches',
      'Audio & video coaching calls',
      'Personalized meal & workout plans',
      'Coach-curated challenges',
    ],
    durationType: SubscriptionCategoryDurationType.annual,
  );

  static final monthSample = SubscriptionCategoryEntity(
    amount: 1000,
    benefits: [
      '1-on-1 access to certified coaches',
      'Audio & video coaching calls',
      'Personalized meal & workout plans',
      'Coach-curated challenges',
    ],
    durationType: SubscriptionCategoryDurationType.monthly,
  );
}
