import 'package:muta_app/features/muta_store/data/datasource/cart/cart_datasource.dart';
import 'package:muta_app/features/muta_store/entities/cart_item_entity.dart';

class CartRepository {
  final CartDatasource cartDatasource;

  CartRepository({required this.cartDatasource});

  Future<void> removeItemFromCart({
    required String productId,
    required String variantId,
  }) async {
    await cartDatasource.removeFromCart(
      productId: productId,
      variantId: variantId,
    );
  }

  Future<void> addItemToCart({
    required String productId,
    required int quantity,
    required String variantId,
  }) async {
    await cartDatasource.addToCart(
      productId: productId,
      quantity: quantity,
      variantid: variantId,
    );
  }

  Future<void> updateCartItem({
    required String productId,
    required int quantity,
    required String variantId,
  }) async {
    await cartDatasource.updateCart(
      productId: productId,
      quantity: quantity,
      variantId: variantId,
    );
  }

  Future<List<CartItemEntity>> getCartItems() async {
    final response = await cartDatasource.getCart();
    final cartItems =
        response.cartItems.map((cartItem) {
          return CartItemEntity(
            variantEntity: cartItem.selectedProductVariant.toVariantEntity(),
            product: cartItem.product.toProductEntity(),
            quantity: cartItem.quantity,
          );
        }).toList();

    return cartItems;
  }
}
