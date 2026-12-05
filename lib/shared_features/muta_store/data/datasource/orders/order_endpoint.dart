abstract class OrdersEndpoint {
  static const createOrder = '/order/create-order';
  static const getUserOrders = '/order/get-user-order';
  static const getCurrentOrderPrice = '/order/get-order-price';
  static String cancelOrder(String id) => '/order/cancel-order/$id';
  static String rateOrder(String id) => '/order/rate-order/$id';
}
