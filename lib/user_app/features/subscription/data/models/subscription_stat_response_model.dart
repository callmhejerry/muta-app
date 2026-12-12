class GiftReceived {
  final String id;
  final String? coachId;
  final GiftUser giftedByUserId;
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
      coachId: json['coachId']?.toString(),
      code: json['code']?.toString() ?? '',
      createdAt: json['createdAt']?.toString() ?? '',
      expiresAt: json['expiresAt']?.toString() ?? '',
      giftedByUserId: GiftUser.fromJson(json['giftedByUserId']),
      id: json['_id']?.toString() ?? '',
      phoneNumber: json['phoneNumber']?.toString() ?? '',
      planId: json['planId']?.toString() ?? '',
      recipientEmail: json['recipientEmail']?.toString() ?? '',
      reference: json['reference']?.toString() ?? '',
      subscriptionCode: json['subscriptionCode']?.toString(),
      updatedAt: json['updatedAt']?.toString() ?? '',
      used: json['used'] == true,
    );
  }

  static List<GiftReceived> fromList(List<dynamic> json) {
    return json
        .whereType<Map>()
        .map((j) => GiftReceived.fromJson(Map<String, dynamic>.from(j)))
        .toList();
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
      coupons: Coupons.fromJson(
        Map<String, dynamic>.from(json['coupons'] ?? {}),
      ),
      subscription: Subscription.fromJson(
        Map<String, dynamic>.from(json['subscription'] ?? {}),
      ),
    );
  }
}

class Coupons {
  final List<Used> used;
  final int usedCount;
  final List<GiftSent> giftsSent;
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
      giftReceived: GiftReceived.fromList(json['giftsReceived'] ?? []),
      giftReceivedCount: (json['giftsReceivedCount'] as num?)?.toInt() ?? 0,
      giftSentCount: (json['giftsSentCount'] as num?)?.toInt() ?? 0,
      giftsSent: GiftSent.fromList(json['giftsSent'] ?? []),
      used: Used.fromList(json['used'] ?? []),
      usedCount: (json['usedCount'] as num?)?.toInt() ?? 0,
    );
  }
}

class Subscription {
  final bool active;
  final dynamic current;
  final int daysLeft;
  final List<SubscriptionHistory> history;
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
      daysLeft: (json['daysLeft'] as num?)?.toInt() ?? 0,
      history: SubscriptionHistory.fromList(json['history'] ?? []),
      historyCount: (json['historyCount'] as num?)?.toInt() ?? 0,
      active: json['active'] == true,
    );
  }
}

class SubscriptionHistory {
  final String id;
  final String userId;
  final String status;
  final String startDate;
  final String currentPeriodEnd;
  final String createdAt;
  final String updatedAt;
  // final String planCode;
  final bool isGift;
  final num amount;

  SubscriptionHistory({
    required this.amount,
    required this.createdAt,
    required this.currentPeriodEnd,
    required this.id,
    required this.isGift,
    // required this.planCode,
    required this.startDate,
    required this.status,
    required this.updatedAt,
    required this.userId,
  });

  factory SubscriptionHistory.fromJson(Map<String, dynamic> json) {
    return SubscriptionHistory(
      createdAt: json['createdAt']?.toString() ?? '',
      currentPeriodEnd: json['currentPeriodEnd']?.toString() ?? '',
      id: json['_id']?.toString() ?? '',
      isGift: json['isGift'] == true,
      amount: (json['amount'] as num?) ?? 0,
      // planCode: json['planCode'],
      startDate: json['startDate']?.toString() ?? '',
      status: json['status']?.toString() ?? '',
      updatedAt: json['updatedAt']?.toString() ?? '',
      userId: json['user']?.toString() ?? '',
    );
  }
  static List<SubscriptionHistory> fromList(List<dynamic> list) {
    return list
        .whereType<Map>()
        .map((l) => SubscriptionHistory.fromJson(Map<String, dynamic>.from(l)))
        .toList();
  }
}

class GiftSent {
  final String id;
  final String code;
  final String planId;
  final GiftUser giftedByUserId;
  final String recipientEmail;
  final String recipientName;
  final String phoneNumber;
  final String expiresAt;
  final bool used;
  final num amount;
  final String createdAt;
  final String updatedAt;

  GiftSent({
    required this.amount,
    required this.code,
    required this.createdAt,
    required this.expiresAt,
    required this.giftedByUserId,
    required this.id,
    required this.phoneNumber,
    required this.planId,
    required this.recipientEmail,
    required this.recipientName,
    required this.updatedAt,
    required this.used,
  });

  factory GiftSent.fromJson(Map<String, dynamic> json) {
    return GiftSent(
      amount: (json['amount'] as num?) ?? 0,
      code: json['code']?.toString() ?? '',
      createdAt: json['createdAt']?.toString() ?? '',
      expiresAt: json['expiresAt']?.toString() ?? '',
      giftedByUserId: GiftUser.fromJson(json['giftedByUserId']),
      id: json['_id']?.toString() ?? '',
      phoneNumber: json['phoneNumber']?.toString() ?? '',
      planId: json['planId']?.toString() ?? '',
      recipientEmail: json['recipientEmail']?.toString() ?? '',
      recipientName: json['recipientName']?.toString() ?? '',
      updatedAt: json['updatedAt']?.toString() ?? '',
      used: json['used'] == true,
    );
  }
  static List<GiftSent> fromList(List<dynamic> list) {
    return list
        .whereType<Map>()
        .map((l) => GiftSent.fromJson(Map<String, dynamic>.from(l)))
        .toList();
  }
}

class Used {
  final String id;
  final String code;
  final String planId;
  final GiftUser giftedByUserId;
  final GiftUser usedByUserId;
  final String recipientEmail;
  final String recipientName;
  final String expiresAt;
  final bool used;
  final String reference;
  final String? subscriptionCode;
  final num amount;
  final String createdAt;
  final String updatedAt;

  Used({
    required this.amount,
    required this.code,
    required this.createdAt,
    required this.expiresAt,
    required this.giftedByUserId,
    required this.id,
    required this.reference,
    required this.subscriptionCode,
    required this.updatedAt,
    required this.usedByUserId,
    required this.planId,
    required this.recipientEmail,
    required this.recipientName,
    required this.used,
  });

  factory Used.fromJson(Map<String, dynamic> json) {
    return Used(
      amount: (json['amount'] as num?) ?? 0,
      code: json['code']?.toString() ?? '',
      planId: json['planId']?.toString() ?? '',
      recipientEmail: json['recipientEmail']?.toString() ?? '',
      recipientName: json['recipientName']?.toString() ?? '',
      createdAt: json['createdAt']?.toString() ?? '',
      expiresAt: json['expiresAt']?.toString() ?? '',
      giftedByUserId: GiftUser.fromJson(json['giftedByUserId']),
      id: json['_id']?.toString() ?? '',
      reference: json['reference']?.toString() ?? '',
      subscriptionCode: json['subscriptionCode']?.toString(),
      updatedAt: json['updatedAt']?.toString() ?? '',
      usedByUserId: GiftUser.fromJson(json['usedByUserId']),
      used: json['used'] == true,
    );
  }
  static List<Used> fromList(List<dynamic> list) {
    return list
        .whereType<Map>()
        .map((l) => Used.fromJson(Map<String, dynamic>.from(l)))
        .toList();
  }
}

class GiftUser {
  final String id;
  final String email;
  final String firstName;
  final String lastName;

  GiftUser({
    required this.email,
    required this.firstName,
    required this.id,
    required this.lastName,
  });

  /// Accepts null / an id string: the person may have deleted their account
  /// (this used to crash the whole Manage Subscription page).
  factory GiftUser.fromJson(dynamic raw) {
    final json = raw is Map
        ? Map<String, dynamic>.from(raw)
        : <String, dynamic>{};
    return GiftUser(
      email: json['email']?.toString() ?? '',
      firstName:
          json['firstName']?.toString() ?? (raw == null ? 'Deleted user' : ''),
      id: json['_id']?.toString() ?? '',
      lastName: json['lastName']?.toString() ?? '',
    );
  }
}
