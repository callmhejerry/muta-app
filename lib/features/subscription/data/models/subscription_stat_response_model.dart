class GiftReceived {
  final String id;
  final String coachId;
  final String giftedByUserId;
  final String planId;
  final String code;
  final String recipientEmail;
  final String phoneNumber;
  final String expiresAt;
  final bool used;
  final String reference;
  final dynamic subscriptionCode;
  final String? createdAt;
  final String? updatedAt;

  GiftReceived({
    required this.coachId,
    required this.code,
    required this.createdAt,
    required this.expiresAt,
    required this.giftedByUserId,
    required this.id,
    required this.phoneNumber,
    required this.planId,
    required this.recipientEmail,
    required this.reference,
    required this.subscriptionCode,
    required this.updatedAt,
    required this.used,
  });

  factory GiftReceived.fromJson(Map<String, dynamic> json) {
    return GiftReceived(
      coachId: json['coachId'],
      code: json['code'],
      createdAt: json['createdAt'],
      expiresAt: json['expiresAt'],
      giftedByUserId: json['giftedByUserId'],
      id: json['_id'],
      phoneNumber: json['phoneNumber'],
      planId: json['planId'],
      recipientEmail: json['recipientEmail'],
      reference: json['reference'],
      subscriptionCode: json['subscriptionCode'],
      updatedAt: json['updatedAt'],
      used: json['used'],
    );
  }

  static List<GiftReceived> fromList(List<dynamic> json) {
    return json.map((j) => GiftReceived.fromJson(j)).toList();
  }
}

class SubscriptionStatResponseModel {
  final Subscription subscription;
  final Coupons coupons;
  SubscriptionStatResponseModel({
    required this.coupons,
    required this.subscription,
  });

  factory SubscriptionStatResponseModel.fromJson(Map<String, dynamic> json) {
    return SubscriptionStatResponseModel(
      coupons: Coupons.fromJson(json['coupons']),
      subscription: Subscription.fromJson(json['subscription']),
    );
  }
}

class Coupons {
  final List<dynamic> used;
  final int usedCount;
  final List<dynamic> giftsSent;
  final int giftSentCount;
  final List<GiftReceived> giftReceived;
  final int giftReceivedCount;

  Coupons({
    required this.giftReceived,
    required this.giftReceivedCount,
    required this.giftSentCount,
    required this.giftsSent,
    required this.used,
    required this.usedCount,
  });

  factory Coupons.fromJson(Map<String, dynamic> json) {
    return Coupons(
      giftReceived: GiftReceived.fromList(json['giftsReceived']),
      giftReceivedCount: json['giftsReceivedCount'],
      giftSentCount: json['giftsSentCount'],
      giftsSent: json['giftsSent'],
      used: json['used'],
      usedCount: json['usedCount'],
    );
  }
}

class Subscription {
  final bool active;
  final dynamic current;
  final int daysLeft;
  final List<dynamic> history;
  final int historyCount;

  Subscription({
    required this.current,
    required this.daysLeft,
    required this.history,
    required this.historyCount,
    required this.active,
  });

  factory Subscription.fromJson(Map<String, dynamic> json) {
    return Subscription(
      current: json['current'],
      daysLeft: json['daysLeft'],
      history: json['history'],
      historyCount: json['historyCount'],
      active: json['active'],
    );
  }
}
