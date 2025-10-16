class InvoiceEntity {
  final int totalItems;
  final String totalAmount;

  InvoiceEntity({required this.totalAmount, required this.totalItems});

  factory InvoiceEntity.fromJson(Map<String, dynamic> json) {
    return InvoiceEntity(
      totalAmount: json['totalAmount'],
      totalItems: json['totalItems'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'totalAmount': totalAmount, 'totalItems': totalItems};
  }
}
