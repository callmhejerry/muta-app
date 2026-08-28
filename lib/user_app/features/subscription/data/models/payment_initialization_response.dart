class PaymentInitializationResponse {
  final String? authorizationUrl;
  final String? accessCode;
  final String? reference;

  PaymentInitializationResponse({
    required this.accessCode,
    required this.authorizationUrl,
    required this.reference,
  });

  factory PaymentInitializationResponse.fromJson(Map<String, dynamic> json) {
    return PaymentInitializationResponse(
      accessCode: json['access_code'],
      authorizationUrl: json['authorization_url'],
      reference: json['reference'],
    );
  }
}
