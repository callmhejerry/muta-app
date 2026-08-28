class CouponListResponseModel {
  final List<CouponResponseModel> coupons;

  CouponListResponseModel({required this.coupons});

  factory CouponListResponseModel.fromJson(List<dynamic> couponsJson) {
    final coupons = couponsJson
        .map((couponJson) => CouponResponseModel.fromJson(couponJson))
        .toList();
    return CouponListResponseModel(coupons: coupons);
  }
}

class CouponResponseModel {
  final String id;
  final String giftedByUserId;
  final String usedByUserId;
  final String planId;
  final String code;
  final String recipientEmail;
  final String phoneNumber;
  final DateTime expiresAt;
  final bool used;
  final String reference;
  final String subscriptionCode;
  final int amount;
  final DateTime createdAt;
  final DateTime updatedAt;

  CouponResponseModel({
    required this.id,
    required this.giftedByUserId,
    required this.usedByUserId,
    required this.planId,
    required this.code,
    required this.recipientEmail,
    required this.phoneNumber,
    required this.expiresAt,
    required this.used,
    required this.reference,
    required this.subscriptionCode,
    required this.amount,
    required this.createdAt,
    required this.updatedAt,
  });

  factory CouponResponseModel.fromJson(Map<String, dynamic> json) {
    return CouponResponseModel(
      id: json['_id'],
      giftedByUserId: json['giftedByUserId'],
      usedByUserId: json['usedByUserId'],
      planId: json['planId'],
      code: json['code'],
      recipientEmail: json['recipientEmail'],
      phoneNumber: json['phoneNumber'],
      expiresAt: DateTime.parse(json['expiresAt']),
      used: json['used'],
      reference: json['reference'],
      subscriptionCode: json['subscriptionCode'],
      amount: json['amount'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }
}
