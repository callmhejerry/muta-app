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
          (json['cartItems'] as List)
              .map((item) => CartItemDto.fromJson(item))
              .toList(),
      totalPrice: json['totalPrice'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'cartItems': cartItems.map((e) => e.toJson()).toList(),
      'totalPrice': totalPrice,
      'totalItems': totalItems,
    };
  }
}

class CartItemDto {
  final ProductDto product;
  final int quantity;

  CartItemDto({required this.product, required this.quantity});

  factory CartItemDto.fromJson(Map<String, dynamic> json) {
    return CartItemDto(
      product: ProductDto.fromJson(json['product']),
      quantity: json['quantity'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {'product': product.toJson(), 'quantity': quantity};
  }
}

class ProductDto {
  final String id;
  final String title;
  final int price;
  final ProductImageDto image;

  ProductDto({
    required this.id,
    required this.title,
    required this.price,
    required this.image,
  });

  factory ProductDto.fromJson(Map<String, dynamic> json) {
    return ProductDto(
      id: json['_id'] as String,
      title: json['title'] as String,
      price: json['price'] as int,
      image: ProductImageDto.fromJson(json['image']),
    );
  }

  Map<String, dynamic> toJson() {
    return {'_id': id, 'title': title, 'price': price, 'image': image.toJson()};
  }
}

class ProductImageDto {
  final String imageUrl;

  ProductImageDto({required this.imageUrl});

  factory ProductImageDto.fromJson(Map<String, dynamic> json) {
    return ProductImageDto(imageUrl: json['imageUrl'] as String);
  }

  Map<String, dynamic> toJson() {
    return {'imageUrl': imageUrl};
  }
}
