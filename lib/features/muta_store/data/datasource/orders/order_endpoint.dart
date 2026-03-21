abstract class OrdersEndpoint {
  static const createOrder = '/order/create-order';
  static const getUserOrders = '/order/get-user-order';
  static const getCurrentOrderPrice = '/orders/get-order-price';
  static String cancelOrder(String id) => '/order/cancel-order/$id';
}
