class OrderPriceResponseDto {
  final num totalAmount;
  final num deliveryFee;

  OrderPriceResponseDto({required this.deliveryFee, required this.totalAmount});

  factory OrderPriceResponseDto.fromJson(Map<String, dynamic> json) {
    return OrderPriceResponseDto(
      deliveryFee: json['deliveryFee'],
      totalAmount: json['totalAmount'],
    );
  }
}
