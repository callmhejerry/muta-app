class CouponBalanceResponseDTO {
  final String userId;
  final int balance;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  CouponBalanceResponseDTO({
    required this.userId,
    required this.balance,
    required this.createdAt,
    required this.updatedAt,
  });

  factory CouponBalanceResponseDTO.fromJson(Map<String, dynamic> json) {
    return CouponBalanceResponseDTO(
      userId: json['userId'],
      balance: json['balance'],
      createdAt: DateTime.tryParse(json['createdAt'] ?? ""),
      updatedAt: DateTime.tryParse(json['updatedAt'] ?? ""),
    );
  }
}
