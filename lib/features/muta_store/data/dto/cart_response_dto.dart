import 'package:muta_app/features/muta_store/data/dto/product_response_dto.dart';

class CartResponseDto {
  final List<CartItemDto> cartItems;
  final int totalItems;
  final int totalPrice;

  CartResponseDto({
    required this.cartItems,
    required this.totalPrice,
    required this.totalItems,
  });

  factory CartResponseDto.fromJson(Map<String, dynamic> json) {
    return CartResponseDto(
      totalItems: json['totalItems'],
      cartItems:
          (json['items'] as List)
              .map((item) => CartItemDto.fromJson(item))
              .toList(),
      totalPrice: json['totalPrice'] as int,
    );
  }
}

class CartItemDto {
  final ProductResponseDto product;
  final Variation selectedProductVariant;
  final int quantity;
  final String id;

  CartItemDto({
    required this.product,
    required this.quantity,
    required this.id,
    required this.selectedProductVariant,
  });

  factory CartItemDto.fromJson(Map<String, dynamic> json) {
    return CartItemDto(
      id: json['_id'],
      product: ProductResponseDto.fromJson(json['product']),
      quantity: json['quantity'] ?? 1,
      selectedProductVariant: Variation.fromJson(json['variation']),
    );
  }
}
