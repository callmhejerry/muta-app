import 'package:muta_app/user_app/features/muta_store/data/datasource/products/product_datasource.dart';
import 'package:muta_app/user_app/features/muta_store/entities/product_category_entity.dart';
import 'package:muta_app/user_app/features/muta_store/entities/product_entity.dart';

class ProductRepository {
  final ProductDatasource productDatasource;
  ProductRepository({required this.productDatasource});

  Future<List<ProductCategoryEntity>> getProductCategories() async {
    final response = await productDatasource.getAllProductCategories();

    return response.map((pc) => pc.toProductCategoryEntity()).toList();
  }

  Future<List<ProductEntity>> getAllProducts({
    String? categoryId,
    int limit = 6,
    int page = 1,
  }) async {
    final response = await productDatasource.getAllProducts(
      categoryId: categoryId,
      page: page,
      limit: limit,
    );
    return response.map((r) => r.toProductEntity()).toList();
  }

  Future<ProductEntity> getProductById({required String productId}) async {
    final response = await productDatasource.getProductById(
      productId: productId,
    );
    return response.toProductEntity();
  }

  Future<dynamic> addProductToFavorite({required String productId}) async {
    await productDatasource.addProductToFavorites(productId: productId);
  }

  Future<List<ProductEntity>> getFavoriteProducts() async {
    final response = await productDatasource.getFavoriteProducts();
    return response.map((p) => p.toProductEntity()).toList();
  }

  Future<dynamic> removeProductFromFavorite({required String productId}) async {
    await productDatasource.removeProductFromFavorites(productId: productId);
  }

  Future<List<ProductEntity>> searchProduct({required String query}) async {
    final response = await productDatasource.searchProduct(query: query);
    return response.map((p) => p.toProductEntity()).toList();
  }

  Future<dynamic> rateProduct({
    required String productId,
    required num rating,
    String? review,
  }) async {
    return await productDatasource.rateProduct(
      productId: productId,
      rating: rating,
      review: review,
    );
  }
}
