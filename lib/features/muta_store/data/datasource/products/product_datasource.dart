import 'package:muta_app/client/app_client.dart';
import 'package:muta_app/features/muta_store/data/datasource/products/product_endpoint.dart';
import 'package:muta_app/features/muta_store/data/dto/product_category_response_dto.dart';
import 'package:muta_app/features/muta_store/data/dto/product_response_dto.dart';

class ProductDatasource {
  final AppClient appClient;

  ProductDatasource({required this.appClient});

  Future<List<ProductResponseDto>> getAllProducts() async {
    final response = await appClient.get(path: ProductEndpoint.getAllProducts);

    return ProductResponseDto.toList(response['data']['message']);
  }

  Future<List<ProductResponseDto>> getFavoriteProducts() async {
    final response = await appClient.get(
      path: ProductEndpoint.getFavoriteProducts,
    );
    return ProductResponseDto.toList(response['data']['message'][0]['product']);
  }

  Future<ProductResponseDto> getProductById({required String productId}) async {
    final response = await appClient.get(
      path: ProductEndpoint.getProductById(productId),
    );
    return ProductResponseDto.fromJson(response['data']['message']);
  }

  Future<dynamic> addProductToFavorites({required String productId}) async {
    final data = {'productId': productId};
    final response = await appClient.put(
      path: ProductEndpoint.addProductToFavorite,
      data: data,
    );
    return response;
  }

  Future<dynamic> removeProductFromFavorites({
    required String productId,
  }) async {
    final data = {'productId': productId};
    final response = await appClient.put(
      path: ProductEndpoint.removeProductFromFavorite,
      data: data,
    );
    return response;
  }

  Future<List<ProductCategoryResponseDto>> getAllProductCategories() async {
    final response = await appClient.get(
      path: ProductEndpoint.getProductCategories,
    );

    return ProductCategoryResponseDto.toList(response);
  }
}
