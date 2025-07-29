import 'package:muta_app/features/muta_store/data/datasource/cart/cart_datasource.dart';
import 'package:muta_app/features/muta_store/entities/cart_item_entity.dart';
import 'package:muta_app/features/muta_store/entities/product_details_entity.dart';
import 'package:muta_app/features/muta_store/entities/product_entity.dart';

class CartRepository {
  final CartDatasource cartDatasource;

  CartRepository({required this.cartDatasource});

  Future<void> addItemToCart({
    required String productId,
    required int quantity,
  }) async {
    cartDatasource.addToCart(productId: productId, quantity: quantity);
  }

  Future<List<CartItemEntity>> getCartItems() async {
    final response = await cartDatasource.getCart();
    final cartItems =
        response.cartItems.map((cartItem) {
          return CartItemEntity(
            id: cartItem.product.id,
            product: ProductEntity(
              description: "",
              name: cartItem.product.title,
              price: cartItem.product.price.toDouble(),
              productImage: cartItem.product.image.imageUrl,
              productDetailsEntity: ProductDetailsEntity(
                colors: [],
                ratings: 0,
                reviews: 0,
                features: [],
                images: [],
                category: "",
                stock: 20,
                sizes: [],
              ),
              id: cartItem.product.id,
            ),
            quantity: cartItem.quantity,
          );
        }).toList();

    return cartItems;
  }
}
