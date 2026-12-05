class OrderPriceLine {
  final String key;
  final String label;
  final num amount;

  const OrderPriceLine({
    required this.key,
    required this.label,
    required this.amount,
  });

  factory OrderPriceLine.fromJson(Map<String, dynamic> json) {
    return OrderPriceLine(
      key: json['key']?.toString() ?? '',
      label: json['label']?.toString() ?? '',
      amount: (json['amount'] as num?) ?? 0,
    );
  }
}

class OrderPriceResponseDto {
  final num totalAmount;
  final num deliveryFee;
  final num subtotal;
  final num vat;
  final num serviceCharge;

  /// Every component of [totalAmount], labelled by the server (#31), e.g.
  /// Items subtotal, Delivery fee, VAT (7.5%), Service charge.
  final List<OrderPriceLine> breakdown;

  OrderPriceResponseDto({
    required this.deliveryFee,
    required this.totalAmount,
    this.subtotal = 0,
    this.vat = 0,
    this.serviceCharge = 0,
    this.breakdown = const [],
  });

  factory OrderPriceResponseDto.fromJson(Map<String, dynamic> json) {
    final total = (json['totalAmount'] as num?) ?? 0;
    final delivery = (json['deliveryFee'] as num?) ?? 0;
    return OrderPriceResponseDto(
      deliveryFee: delivery,
      totalAmount: total,
      subtotal: (json['subtotal'] as num?) ?? (total - delivery),
      vat: (json['vat'] as num?) ?? 0,
      serviceCharge: (json['serviceCharge'] as num?) ?? 0,
      breakdown: (json['breakdown'] as List? ?? [])
          .whereType<Map>()
          .map((e) => OrderPriceLine.fromJson(Map<String, dynamic>.from(e)))
          .toList(),
    );
  }
}
