abstract class ProductEndpoint {
  static const getAllProducts = '/products/get-all-products';
  static String getProductById(String id) => '/products/get-product/$id';
  static String addProductToFavorite = '/products/add-product-to-favorite';
  static String getFavoriteProducts = '/products/get-favorites';
  static String removeProductFromFavorite =
      '/products/remove-product-from-favorite';
  static const getProductCategories = '/products/get-all-product-categories';
  static String rateProduct(String productId) =>
      '/products/review-product/$productId';
  static const searchForProduct = '/products/search-product-title';
}
