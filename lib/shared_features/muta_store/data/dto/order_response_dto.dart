import 'package:muta_app/shared_features/muta_store/data/dto/product_response_dto.dart';
import 'package:muta_app/shared_features/muta_store/entities/order_entity.dart';
import 'package:muta_app/shared_features/muta_store/entities/order_status.dart';

class OrderResponseDto {
  final ShippingAddressResponseDto shippingAddress;
  final String orderId;
  final String userId;
  final List<OrderItemDto> items;
  final double totalAmount;
  final String paymentStatus;
  final String paymentMethod;
  final String orderStatus;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? paymentDate;
  final String? paymentReference;
  final int version;
  final double? deliveryPrice;
  final int? reviewRating;

  OrderResponseDto({
    required this.shippingAddress,
    required this.orderId,
    required this.userId,
    required this.items,
    required this.totalAmount,
    required this.paymentStatus,
    required this.paymentMethod,
    required this.orderStatus,
    required this.createdAt,
    required this.updatedAt,
    required this.deliveryPrice,
    this.paymentDate,
    this.paymentReference,
    this.version = 0,
    this.reviewRating,
  });

  factory OrderResponseDto.fromJson(Map<String, dynamic> json) {
    final rawItems = (json['items'] as List<dynamic>? ?? const []);
    return OrderResponseDto(
      deliveryPrice: _parseSafeDouble(json['deliveryPrice']),
      reviewRating: (json['review'] is Map)
          ? (json['review']['rating'] as num?)?.toInt()
          : null,
      shippingAddress: ShippingAddressResponseDto.fromJson(
        Map<String, dynamic>.from(
          (json['shippingAddress'] as Map<String, dynamic>? ?? const {}),
        ),
      ),
      orderId: json['_id']?.toString() ?? '',
      userId: json['userId']?.toString() ?? '',
      items: rawItems
          .map<Map<String, dynamic>>(
            (item) => Map<String, dynamic>.from(
              (item as Map<String, dynamic>? ?? const {}),
            ),
          )
          .map(OrderItemDto.fromJson)
          .toList(),
      // the API can send whole numbers (int); `final double` used to throw
      totalAmount: (json['totalAmount'] as num? ?? 0).toDouble(),
      paymentStatus: json['paymentStatus']?.toString() ?? '',
      paymentMethod: json['paymentMethod']?.toString() ?? '',
      orderStatus: json['orderStatus']?.toString() ?? '',
      createdAt: _parseDate(json['createdAt']),
      updatedAt: _parseDate(json['updatedAt']),
      paymentDate: _tryParseDate(json['paymentDate']),
      paymentReference: json['paymentReference']?.toString(),
      version: (json['__v'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'shippingAddress': shippingAddress.toJson(),
      '_id': orderId,
      'userId': userId,
      'items': items.map((item) => item.toJson()).toList(),
      'totalAmount': totalAmount,
      'paymentStatus': paymentStatus,
      'paymentMethod': paymentMethod,
      'orderStatus': orderStatus,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'paymentDate': paymentDate?.toIso8601String(),
      'paymentReference': paymentReference,
      '__v': version,
    };
  }

  static List<OrderResponseDto> toList(List<dynamic> orders) {
    return orders
        .whereType<Map<String, dynamic>>()
        .map(OrderResponseDto.fromJson)
        .toList();
  }

  OrderEntity toOrderItemEntity() {
    final orderItems = items.map((item) => item.toOrderItemEntity()).toList();
    final totalItems = items.length;
    final totalQuantity = items.fold<int>(
      0,
      (sum, item) => sum + item.quantity,
    );

    return OrderEntity(
      id: orderId,
      dateOrdered: createdAt,
      paymentReference: paymentReference,
      paymentStatus: paymentStatus,
      deliveryFee: deliveryPrice ?? 0,
      paymentMethod: paymentMethod,
      quantity: totalQuantity,
      totalAmount: totalAmount,
      totalItems: totalItems,
      paymentDate: paymentDate ?? createdAt,
      items: orderItems,
      status: _mapOrderStatus(orderStatus),
      myRating: reviewRating,
    );
  }

  static double? _parseSafeDouble(dynamic value) {
    if (value == null) return null;
    if (value is int) return value.toDouble();
    if (value is num) return value.toDouble(); // Safely converts int to double
    if (value is String) return double.tryParse(value);
    return null;
  }

  static DateTime _parseDate(dynamic value) {
    if (value is DateTime) {
      return value;
    }
    if (value is String && value.isNotEmpty) {
      return DateTime.parse(value).toLocal();
    }
    return DateTime.now();
  }

  static DateTime? _tryParseDate(dynamic value) {
    if (value is DateTime) {
      return value;
    }
    if (value is String && value.isNotEmpty) {
      return DateTime.tryParse(value);
    }
    return null;
  }

  static OrderStatus _mapOrderStatus(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
        return OrderStatus.pending;
      case 'processing':
        return OrderStatus.processing;
      case 'sent':
      case 'shipped':
        return OrderStatus.sent;
      case 'cancelled':
        return OrderStatus.cancelled;
      case 'delivered':
        return OrderStatus.delivered;
      default:
        return OrderStatus.pending;
    }
  }
}

class OrderItemDto {
  final ProductResponseDto product;
  final int quantity;
  final double price;
  final String id;
  final Map<String, dynamic> _productJson;

  OrderItemDto({
    required this.product,
    required this.quantity,
    required this.price,
    required this.id,
    required this._productJson,
  });

  factory OrderItemDto.fromJson(Map<String, dynamic> json) {
    final productMap = Map<String, dynamic>.from(
      (json['product'] as Map<String, dynamic>? ?? const {}),
    );
    return OrderItemDto(
      product: ProductResponseDto.fromJson(productMap),
      quantity: (json['quantity'] as num?)?.toInt() ?? 0,
      price: (json['price'] as num?)?.toDouble() ?? 0,
      id: json['_id']?.toString() ?? '',
      productJson: productMap,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'product': Map<String, dynamic>.from(_productJson),
      'quantity': quantity,
      'price': price,
      '_id': id,
    };
  }

  OrderItemEntity toOrderItemEntity() {
    return OrderItemEntity(
      id: id,
      price: price,
      productEntity: product.toProductEntity(),
      quantity: quantity,
    );
  }
}

class ShippingAddressResponseDto {
  final String fullName;
  final String phoneNumber;
  final String address;
  final String region;
  final String city;
  final String? deliveryNote;

  ShippingAddressResponseDto({
    required this.address,
    required this.city,
    required this.fullName,
    required this.phoneNumber,
    required this.region,
    this.deliveryNote,
  });

  factory ShippingAddressResponseDto.fromJson(Map<String, dynamic> json) {
    return ShippingAddressResponseDto(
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
