enum SubscriptionCategoryDurationType {
  monthly,
  annual;

  static SubscriptionCategoryDurationType fromName(String name) {
    if (name == SubscriptionCategoryDurationType.annual.name) {
      return SubscriptionCategoryDurationType.annual;
    } else if (name.toLowerCase() == 'yearly') {
      return .annual;
    }
    return SubscriptionCategoryDurationType.monthly;
  }
}

class SubscriptionCategoryEntity {
  final SubscriptionCategoryDurationType durationType;
  final double amount;
  final String paystackSubscriptionCode;
  final String id;

  SubscriptionCategoryEntity({
    required this.amount,
    required this.durationType,
    required this.paystackSubscriptionCode,
    required this.id,
  });

  factory SubscriptionCategoryEntity.fromJson(Map<String, dynamic> json) {
    return SubscriptionCategoryEntity(
      amount: json['amount'],
      paystackSubscriptionCode: json['paystackSubscriptionCode'],

      id: json['id'],
      durationType: SubscriptionCategoryDurationType.fromName(
        json['durationType'],
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'durationType': durationType.name,
      'amount': amount,
      'paystackSubscriptionCode': paystackSubscriptionCode,
      'id': id,
    };
  }

  static final annualSample = SubscriptionCategoryEntity(
    id: "sdsfsdf",
    paystackSubscriptionCode: 'wewewe',
    amount: 3000,
    durationType: SubscriptionCategoryDurationType.annual,
  );

  static final monthSample = SubscriptionCategoryEntity(
    amount: 1000,
    id: 'eweewr',
    paystackSubscriptionCode: 'dfdfdf',
    durationType: SubscriptionCategoryDurationType.monthly,
  );
}
