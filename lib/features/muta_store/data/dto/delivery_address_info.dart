class DeliveryAddressInfo {
  final String fullName;
  final String phoneNumber;
  final String address;
  final String region;
  final String city;
  final String? deliveryNote;

  DeliveryAddressInfo({
    required this.address,
    required this.city,
    required this.fullName,
    required this.phoneNumber,
    required this.region,
    this.deliveryNote,
  });

  factory DeliveryAddressInfo.fromJson(Map<String, dynamic> json) {
    return DeliveryAddressInfo(
      address: json['address']?.toString() ?? '',
      city: json['city']?.toString() ?? '',
      fullName: json['fullName']?.toString() ?? '',
      phoneNumber: json['phoneNumber']?.toString() ?? '',
      region: json['region']?.toString() ?? '',
      deliveryNote: json['deliveryNote']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'fullName': fullName,
      'phoneNumber': phoneNumber,
      'address': address,
      'region': region,
      'city': city,
      if (deliveryNote != null && deliveryNote!.isNotEmpty)
        'deliveryNote': deliveryNote,
    };
  }
}
