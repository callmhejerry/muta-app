import 'package:muta_app/features/muta_store/entities/product_entity.dart';

class CartItemEntity {
  final String id; // Unique identifier for cart item
  final ProductEntity product;
  final String? selectedColor;
  final String? selectedSize;
  final int quantity;

  CartItemEntity({
    required this.id,
    required this.product,
    this.selectedColor,
    this.selectedSize,
    required this.quantity,
  });

  CartItemEntity copyWith({
    String? id,
    ProductEntity? product,
    String? selectedColor,
    String? selectedSize,
    int? quantity,
  }) {
    return CartItemEntity(
      id: id ?? this.id,
      product: product ?? this.product,
      selectedColor: selectedColor ?? this.selectedColor,
      selectedSize: selectedSize ?? this.selectedSize,
      quantity: quantity ?? this.quantity,
    );
  }

  // Generate unique cart item ID based on product and variants
  static String generateCartItemId(
    String productId,
    String? color,
    String? size,
  ) {
    return '$productId-${color ?? 'no_color'}-${size ?? 'no_size'}';
  }

  double get totalPrice => product.price * quantity;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CartItemEntity && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}
