import 'package:muta_app/client/app_client.dart';
import 'package:muta_app/features/muta_store/data/datasource/product_endpoint.dart';
import 'package:muta_app/features/muta_store/data/dto/product_response_dto.dart';

class ProductDatasource {
  final AppClient appClient;

  ProductDatasource({required this.appClient});

  Future<List<ProductResponseDto>> getAllProducts() async {
    final response = await appClient.get(path: ProductEndpoint.getAllProducts);

    return ProductResponseDto.toList(response['data']['message']);
  }

  Future<ProductResponseDto> getProductById({required String productId}) async {
    final response = await appClient.get(
      path: ProductEndpoint.getProductById(productId),
    );
    return ProductResponseDto.fromJson(response['data']['message']);
  }
}
