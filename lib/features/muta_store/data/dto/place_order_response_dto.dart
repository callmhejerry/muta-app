class PlaceOrderResponseDto {
  final String id;
  final String userId;
  final List<PlaceOrderItemDto> items;
  final ShippingAddressDto shippingAddress;
  final int totalAmount;
  final String paymentStatus;
  final String paymentMethod;
  final String orderStatus;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int version;
  final PaymentInfo paymentInfo;

  PlaceOrderResponseDto({
    required this.id,
    required this.userId,
    required this.items,
    required this.shippingAddress,
    required this.totalAmount,
    required this.paymentStatus,
    required this.paymentMethod,
    required this.orderStatus,
    required this.createdAt,
    required this.updatedAt,
    required this.version,
    required this.paymentInfo,
  });

  factory PlaceOrderResponseDto.fromJson(
    Map<String, dynamic> json,
    Map<String, dynamic> paymentInfo,
  ) {
    return PlaceOrderResponseDto(
      id: json['_id'] as String,
      userId: json['userId'] as String,
      items:
          (json['items'] as List<dynamic>)
              .map((item) => PlaceOrderItemDto.fromJson(item))
              .toList(),
      shippingAddress: ShippingAddressDto.fromJson(
        json['shippingAddress'] as Map<String, dynamic>,
      ),
      totalAmount: (json['totalAmount'] as num).toInt(),
      paymentStatus: json['paymentStatus'] as String,
      paymentMethod: json['paymentMethod'] as String,
      orderStatus: json['orderStatus'] as String,
      paymentInfo: PaymentInfo.fromJson(paymentInfo['data']),
      createdAt: DateTime.parse(json['createdAt'] as String).toLocal(),
      updatedAt: DateTime.parse(json['updatedAt'] as String).toLocal(),
      version:
          json['__v'] is int
              ? json['__v'] as int
              : int.tryParse('${json['__v']}') ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'userId': userId,
      'items': items.map((item) => item.toJson()).toList(),
      'shippingAddress': shippingAddress.toJson(),
      'totalAmount': totalAmount,
      'paymentStatus': paymentStatus,
      'paymentMethod': paymentMethod,
      'orderStatus': orderStatus,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      '__v': version,
    };
  }
}

class PlaceOrderItemDto {
  final String id;
  final String productId;
  final int quantity;
  final num price;

  PlaceOrderItemDto({
    required this.id,
    required this.productId,
    required this.quantity,
    required this.price,
  });

  factory PlaceOrderItemDto.fromJson(Map<String, dynamic> json) {
    return PlaceOrderItemDto(
      id: json['_id'] as String,
      productId: json['product'] as String,
      quantity: (json['quantity'] as num).toInt(),
      price: json['price'] as num,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'product': productId,
      'quantity': quantity,
      'price': price,
    };
  }
}

class ShippingAddressDto {
  final String fullName;
  final String phoneNumber;
  final String address;
  final String region;
  final String city;
  final String? deliveryNote;

  ShippingAddressDto({
    required this.fullName,
    required this.phoneNumber,
    required this.address,
    required this.region,
    required this.city,
    required this.deliveryNote,
  });

  factory ShippingAddressDto.fromJson(Map<String, dynamic> json) {
    return ShippingAddressDto(
      fullName: json['fullName'] as String,
      phoneNumber: json['phoneNumber'] as String,
      address: json['address'] as String,
      region: json['region'] as String,
      city: json['city'] as String,
      deliveryNote: json['deliveryNote'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'fullName': fullName,
      'phoneNumber': phoneNumber,
      'address': address,
      'region': region,
      'city': city,
      'deliveryNote': deliveryNote,
    };
  }
}

class PaymentInfo {
  final String authorizationUrl;
  final String accessCode;
  final String reference;

  PaymentInfo({
    required this.accessCode,
    required this.authorizationUrl,
    required this.reference,
  });

  factory PaymentInfo.fromJson(Map<String, dynamic> json) {
    return PaymentInfo(
      accessCode: json['access_code'],
      authorizationUrl: json['authorization_url'],
      reference: json['reference'],
    );
  }
}
