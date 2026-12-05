import 'package:muta_app/shared_features/muta_store/data/datasource/orders/order_datasource.dart';
import 'package:muta_app/shared_features/muta_store/data/dto/order_price_response_dto.dart';
import 'package:muta_app/shared_features/muta_store/data/dto/place_order_response_dto.dart';
import 'package:muta_app/shared_features/muta_store/entities/order_entity.dart';

class OrdersRepository {
  final OrderDatasource datasource;

  OrdersRepository({required this.datasource});

  Future<PlaceOrderResponseDto> createOrder({
    required String? orderId,
    required String paymentMethod,
    required String fullName,
    required String address,
    required String phoneNumber,
    required String city,
    required String region,
    required String? deliveryNote,
  }) async {
    return await datasource.createOrder(
      orderId: orderId,
      deliveryNote: deliveryNote,
      paymentMethod: paymentMethod,
      fullname: fullName,
      address: address,
      phoneNumber: phoneNumber,
      region: region,
      city: city,
    );
  }

  Future<List<OrderEntity>> getOrders() async {
    final resposne = await datasource.getOrders();
    return resposne.map((e) => e.toOrderItemEntity()).toList();
  }

  Future<dynamic> cancelOrder({required String orderId}) async {
    final resposne = await datasource.cancelOrder(orderId: orderId);
    return resposne;
  }

  Future<void> rateOrder({
    required String orderId,
    required int rating,
    String? comment,
  }) async {
    await datasource.rateOrder(
      orderId: orderId,
      rating: rating,
      comment: comment,
    );
  }

  Future<OrderPriceResponseDto> getCurrentOrderPrice() {
    return datasource.getCurrentOrderPrice();
  }
}
