import 'package:muta_app/client/app_client.dart';
import 'package:muta_app/user_app/features/muta_store/data/datasource/orders/order_endpoint.dart';
import 'package:muta_app/user_app/features/muta_store/data/dto/order_price_response_dto.dart';
import 'package:muta_app/user_app/features/muta_store/data/dto/order_response_dto.dart';
import 'package:muta_app/user_app/features/muta_store/data/dto/place_order_response_dto.dart';

class OrderDatasource {
  final AppClient appClient;

  OrderDatasource({required this.appClient});

  Future<PlaceOrderResponseDto> createOrder({
    required String? orderId,
    required String paymentMethod,
    required String fullname,
    required String address,
    required String phoneNumber,
    required String region,
    required String city,
    String? deliveryNote,
  }) async {
    final data = {
      'orderId': ?orderId,
      'paymentMethod': paymentMethod,
      'shippingAddress': {
        'address': address,
        'fullName': fullname,
        'phoneNumber': phoneNumber,
        'city': city,
        'region': region,
        if (deliveryNote != null && deliveryNote.isNotEmpty)
          'deliveryNote': deliveryNote,
      },
    };

    final response = await appClient.post(
      path: OrdersEndpoint.createOrder,
      data: data,
    );
    return PlaceOrderResponseDto.fromJson(
      response['data']['order'],
      response['data']['paymentLink'],
    );
  }

  Future<List<OrderResponseDto>> getOrders() async {
    final response = await appClient.get(path: OrdersEndpoint.getUserOrders);
    return OrderResponseDto.toList(response['data']['message']);
  }

  Future<dynamic> cancelOrder({required String orderId}) async {
    return await appClient.patch(path: OrdersEndpoint.cancelOrder(orderId));
  }

  Future<OrderPriceResponseDto> getCurrentOrderPrice() async {
    final response = await appClient.get(
      path: OrdersEndpoint.getCurrentOrderPrice,
    );

    return OrderPriceResponseDto.fromJson(response['data']['message']);
  }
}
