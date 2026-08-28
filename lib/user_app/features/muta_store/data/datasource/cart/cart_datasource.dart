import 'package:muta_app/client/app_client.dart';
import 'package:muta_app/user_app/features/muta_store/data/datasource/cart/cart_endpoint.dart';
import 'package:muta_app/user_app/features/muta_store/data/dto/cart_response_dto.dart';

class CartDatasource {
  final AppClient appClient;

  CartDatasource({required this.appClient});

  Future<CartResponseDto> getCart() async {
    final response = await appClient.get(path: CartEndpoint.getCart);
    return CartResponseDto.fromJson(response['data']['cart']);
  }

  Future<dynamic> updateCart({
    required String productId,
    required String variantId,
    required int quantity,
  }) async {
    final data = {
      'productId': productId,
      'quantity': quantity,
      'variationId': variantId,
    };

    final response = await appClient.put(
      path: CartEndpoint.updateCart,
      data: data,
    );

    return response;
  }

  Future<dynamic> removeFromCart({
    required String productId,
    required String variantId,
  }) async {
    final data = {'productId': productId, 'variationId': variantId};

    final response = await appClient.put(
      path: CartEndpoint.removeFromCart,
      data: data,
    );

    return response;
  }

  Future<dynamic> addToCart({
    required String productId,
    required int quantity,
    required String variantid,
  }) async {
    final data = {
      'productId': productId,
      'quantity': quantity,
      'variationId': variantid,
    };

    final response = await appClient.post(
      path: CartEndpoint.addToCart,
      data: data,
    );

    return response;
  }
}
