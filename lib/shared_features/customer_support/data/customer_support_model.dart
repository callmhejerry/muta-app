class CustomerSupportModel {
  final String whatsAppNumber;
  final String supportEmail;
  final String supportPhoneNumber;

  CustomerSupportModel({
    required this.whatsAppNumber,
    required this.supportEmail,
    required this.supportPhoneNumber,
  });

  factory CustomerSupportModel.fromJson(Map<String, dynamic> json) {
    return CustomerSupportModel(
      whatsAppNumber: json['whatsappNumber'] as String,
      supportEmail: json['supportEmail'] as String,
      supportPhoneNumber: json['supportCall'] as String,
    );
  }
}
