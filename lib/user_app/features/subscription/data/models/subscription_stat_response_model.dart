import 'package:muta_app/user_app/features/subscription/data/models/active_subcription_response_model.dart';

class GiftReceived {
  final String id;
  final String coachId;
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
      coachId: json['coachId'],
      code: json['code'],
      createdAt: json['createdAt'],
      expiresAt: json['expiresAt'],
      giftedByUserId: GiftUser.fromJson(json['giftedByUserId']),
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
      giftReceived: GiftReceived.fromList(json['giftsReceived']),
      giftReceivedCount: json['giftsReceivedCount'],
      giftSentCount: json['giftsSentCount'],
      giftsSent: GiftSent.fromList(json['giftsSent']),
      used: Used.fromList(json['used']),
      usedCount: json['usedCount'],
    );
  }
}

class Subscription {
  final bool active;
  final ActiveSubcriptionResponseModel? current;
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
      current: json['current'] == null
          ? null
          : ActiveSubcriptionResponseModel.fromJson(json['current']),
      daysLeft: json['daysLeft'],
      history: SubscriptionHistory.fromList(json['history']),
      historyCount: json['historyCount'],
      active: json['active'],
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

  SubscriptionHistory({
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
      createdAt: json['createdAt'],
      currentPeriodEnd: json['currentPeriodEnd'],
      id: json['_id'],
      isGift: json['isGift'],
      // planCode: json['planCode'],
      startDate: json['startDate'],
      status: json['status'],
      updatedAt: json['updatedAt'],
      userId: json['user'],
    );
  }
  static List<SubscriptionHistory> fromList(List<dynamic> list) {
    return list.map((l) => SubscriptionHistory.fromJson(l)).toList();
  }
}

class GiftSent {
  final String id;
  final String code;
  final String planId;
  final String giftedByUserId;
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
      amount: json['amount'],
      code: json['code'],
      createdAt: json['createdAt'],
      expiresAt: json['expiresAt'],
      giftedByUserId: json['giftedByUserId'],
      id: json['_id'],
      phoneNumber: json['phoneNumber'],
      planId: json['planId'],
      recipientEmail: json['recipientEmail'],
      recipientName: json['recipientName'],
      updatedAt: json['updatedAt'],
      used: json['used'],
    );
  }
  static List<GiftSent> fromList(List<dynamic> list) {
    return list.map((l) => GiftSent.fromJson(l)).toList();
  }
}

class Used {
  final String id;
  final String code;
  final String planId;
  final String giftedByUserId;
  final String usedByUserId;
  final String recipientEmail;
  final String recipientName;
  final String expiresAt;
  final bool used;
  final String reference;
  final String subscriptionCode;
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
      amount: json['amount'],
      code: json['code'],
      planId: json['planId'],
      recipientEmail: json['recipientEmail'],
      recipientName: json['recipientName'],
      createdAt: json['createdAt'],
      expiresAt: json['expiresAt'],
      giftedByUserId: json['giftedByUserId'],
      id: json['_id'],
      reference: json['reference'],
      subscriptionCode: json['subscriptionCode'],
      updatedAt: json['updatedAt'],
      usedByUserId: json['usedByUserId'],
      used: json['used'],
    );
  }
  static List<Used> fromList(List<dynamic> list) {
    return list.map((l) => Used.fromJson(l)).toList();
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

  factory GiftUser.fromJson(Map<String, dynamic> json) {
    return GiftUser(
      email: json['email'],
      firstName: json['firstName'],
      id: json['_id'],
      lastName: json['lastName'],
    );
  }
}
