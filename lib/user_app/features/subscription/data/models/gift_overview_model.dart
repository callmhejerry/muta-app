/// Data for the dedicated Gift page (#15), from GET /users/gift-overview.
class GiftOverviewModel {
  final bool isFirstTimeGifter;
  final GiftStats stats;
  final num couponBalance;
  final List<PreviousRecipient> previousRecipients;
  final List<GiftItem> sent;
  final List<GiftItem> received;
  final List<String> howItWorks;

  const GiftOverviewModel({
    required this.isFirstTimeGifter,
    required this.stats,
    required this.couponBalance,
    required this.previousRecipients,
    required this.sent,
    required this.received,
    required this.howItWorks,
  });

  factory GiftOverviewModel.fromJson(Map<String, dynamic> json) {
    List<T> list<T>(String key, T Function(Map<String, dynamic>) map) =>
        (json[key] as List? ?? [])
            .whereType<Map>()
            .map((e) => map(Map<String, dynamic>.from(e)))
            .toList();
    return GiftOverviewModel(
      isFirstTimeGifter: json['isFirstTimeGifter'] == true,
      stats: GiftStats.fromJson(
        Map<String, dynamic>.from(json['stats'] as Map? ?? {}),
      ),
      couponBalance: (json['couponBalance'] as num?) ?? 0,
      previousRecipients: list(
        'previousRecipients',
        PreviousRecipient.fromJson,
      ),
      sent: list('sent', GiftItem.fromJson),
      received: list('received', GiftItem.fromJson),
      howItWorks: (json['howItWorks'] as List? ?? [])
          .map((e) => e.toString())
          .toList(),
    );
  }
}

class GiftStats {
  final int sent;
  final int received;
  final int usedBySentRecipients;
  final int usedByMe;
  final int pendingSent;

  const GiftStats({
    this.sent = 0,
    this.received = 0,
    this.usedBySentRecipients = 0,
    this.usedByMe = 0,
    this.pendingSent = 0,
  });

  int get used => usedBySentRecipients + usedByMe;

  factory GiftStats.fromJson(Map<String, dynamic> json) {
    int n(String k) => (json[k] as num?)?.toInt() ?? 0;
    return GiftStats(
      sent: n('sent'),
      received: n('received'),
      usedBySentRecipients: n('usedBySentRecipients'),
      usedByMe: n('usedByMe'),
      pendingSent: n('pendingSent'),
    );
  }
}

class PreviousRecipient {
  final String? name;
  final String? email;
  final String? phoneNumber;
  final int timesGifted;
  final DateTime? lastGiftedAt;

  const PreviousRecipient({
    this.name,
    this.email,
    this.phoneNumber,
    this.timesGifted = 1,
    this.lastGiftedAt,
  });

  String get displayName => (name?.trim().isNotEmpty ?? false)
      ? name!.trim()
      : (email ?? phoneNumber ?? 'Friend');

  factory PreviousRecipient.fromJson(Map<String, dynamic> json) {
    return PreviousRecipient(
      name: json['recipientName'] as String?,
      email: json['recipientEmail'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      timesGifted: (json['timesGifted'] as num?)?.toInt() ?? 1,
      lastGiftedAt: DateTime.tryParse(json['lastGiftedAt']?.toString() ?? ''),
    );
  }
}

class GiftItem {
  final String id;
  final String code;
  final String status; // pending | redeemed | expired | refunded
  final String? recipientName;
  final String? recipientEmail;
  final String? senderName;
  final num amount;
  final String? duration;
  final DateTime? createdAt;
  final DateTime? expiresAt;

  const GiftItem({
    required this.id,
    required this.code,
    required this.status,
    this.recipientName,
    this.recipientEmail,
    this.senderName,
    this.amount = 0,
    this.duration,
    this.createdAt,
    this.expiresAt,
  });

  factory GiftItem.fromJson(Map<String, dynamic> json) {
    final sender = json['giftedByUserId'];
    final plan = json['plan'];
    return GiftItem(
      id: json['_id']?.toString() ?? '',
      code: json['code']?.toString() ?? '',
      status: json['status']?.toString() ?? 'pending',
      recipientName: json['recipientName'] as String?,
      recipientEmail: json['recipientEmail'] as String?,
      senderName: sender is Map
          ? '${sender['firstName'] ?? ''} ${sender['lastName'] ?? ''}'.trim()
          : null,
      amount: (json['amount'] as num?) ?? 0,
      duration: (plan is Map ? plan['duration'] : json['duration'])?.toString(),
      createdAt: DateTime.tryParse(json['createdAt']?.toString() ?? ''),
      expiresAt: DateTime.tryParse(json['expiresAt']?.toString() ?? ''),
    );
  }
}
