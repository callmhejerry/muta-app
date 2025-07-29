import 'package:muta_app/features/muta_store/data/datasource/products/product_datasource.dart';
import 'package:muta_app/features/muta_store/entities/product_entity.dart';

class ProductRepository {
  final ProductDatasource productDatasource;
  ProductRepository({required this.productDatasource});

  Future<List<ProductEntity>> getAllProducts() async {
    final response = await productDatasource.getAllProducts();
    return response.map((r) => r.toProductEntity()).toList();
  }

  Future<ProductEntity> getProductById({required String productId}) async {
    final response = await productDatasource.getProductById(
      productId: productId,
    );
    return response.toProductEntity();
  }

  Future<dynamic> addProductToFavorite({required String productId}) async {}

  Future<dynamic> removeProductFromFavorite({
    required String productId,
  }) async {}
}
