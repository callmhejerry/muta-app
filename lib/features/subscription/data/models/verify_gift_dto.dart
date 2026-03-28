class VerifyGiftDto {
  final String giftCode;
  final String? email;
  final String? phoneNumber;

  const VerifyGiftDto({
    required this.email,
    required this.giftCode,
    required this.phoneNumber,
  });

  factory VerifyGiftDto.fromJson(Map<String, dynamic> json) {
    return VerifyGiftDto(
      email: json['email'],
      giftCode: json['code'],
      phoneNumber: json['phoneNumber'],
    );
  }
}
// MUTAG-8G9XTR57