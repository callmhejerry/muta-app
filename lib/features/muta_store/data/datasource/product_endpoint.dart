abstract class ProductEndpoint {
  static const getAllProducts = '/products/get-all-products';
  static String getProductById(String id) => '/products/get-product/$id';
}
