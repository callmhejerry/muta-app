import 'package:muta_app/features/muta_store/data/datasource/cart/cart_datasource.dart';
import 'package:muta_app/features/muta_store/entities/cart_item_entity.dart';
import 'package:muta_app/features/muta_store/entities/product_category_entity.dart';
import 'package:muta_app/features/muta_store/entities/product_details_entity.dart';
import 'package:muta_app/features/muta_store/entities/product_entity.dart';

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
            variantEntity: ProductVariantEntity.sample,
            product: ProductEntity(
              isFavorite: false,
              description: "",
              name: cartItem.product.title,
              price: cartItem.product.price.toDouble(),
              productImage: cartItem.product.image.imageUrl,
              productDetailsEntity: ProductDetailsEntity(
                options: ProductOptions.sample,
                ratings: 0,
                reviews: 0,
                features: [],
                productVariants: [],
                category: ProductCategoryEntity(id: "id", title: "title"),
                stock: 20,
              ),
              id: cartItem.product.id,
            ),
            quantity: cartItem.quantity,
          );
        }).toList();

    return cartItems;
  }
}
