import 'package:muta_app/user_app/features/muta_store/entities/product_details_entity.dart';
import 'package:muta_app/user_app/features/muta_store/entities/product_entity.dart';

class CartItemEntity {
  final ProductVariantEntity variantEntity;
  final ProductEntity product;
  int quantity;

  CartItemEntity copyWith({int? quantity}) {
    return CartItemEntity(
      variantEntity: variantEntity,
      product: product,
      quantity: quantity ?? this.quantity,
    );
  }

  CartItemEntity({
    required this.variantEntity,
    required this.product,
    this.quantity = 1,
  });

  // Equality by variantId so blue-42 and red-40 are distinct lines:
  @override
  bool operator ==(Object other) =>
      other is CartItemEntity && other.variantEntity.id == variantEntity.id;
  @override
  int get hashCode => variantEntity.hashCode;
}
