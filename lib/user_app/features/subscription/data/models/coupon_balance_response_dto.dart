class CouponBalanceResponseDTO {
  final String userId;
  final int balance;

  CouponBalanceResponseDTO({required this.userId, required this.balance});

  factory CouponBalanceResponseDTO.fromJson(Map<String, dynamic> json) {
    return CouponBalanceResponseDTO(
      userId: json['userId'],
      balance: json['balance'],
    );
  }
}
