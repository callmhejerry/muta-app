abstract class OrdersEndpoint {
  static const createOrder = '/order/create-order';
  static const getUserOrders = '/order/get-user-order';
  static String cancelOrder(String id) => '/order/cancel-order/$id';
}
