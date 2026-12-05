import 'package:muta_app/client/app_client.dart';
import 'package:muta_app/shared_features/muta_store/data/datasource/orders/order_endpoint.dart';
import 'package:muta_app/shared_features/muta_store/data/dto/order_price_response_dto.dart';
import 'package:muta_app/shared_features/muta_store/data/dto/order_response_dto.dart';
import 'package:muta_app/shared_features/muta_store/data/dto/place_order_response_dto.dart';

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

  Future<dynamic> cancelOrder({required String orderId, String? reason}) async {
    // The API route is PUT; PATCH returned 501 on the current server (#32).
    return await appClient.put(
      path: OrdersEndpoint.cancelOrder(orderId),
      data: {'reason': ?reason},
    );
  }

  /// #23 — rate a delivered order (1–5) with an optional comment.
  Future<dynamic> rateOrder({
    required String orderId,
    required int rating,
    String? comment,
  }) async {
    return await appClient.post(
      path: OrdersEndpoint.rateOrder(orderId),
      data: {
        'rating': rating,
        if (comment != null && comment.trim().isNotEmpty)
          'comment': comment.trim(),
      },
    );
  }

  Future<OrderPriceResponseDto> getCurrentOrderPrice() async {
    final response = await appClient.get(
      path: OrdersEndpoint.getCurrentOrderPrice,
    );

    return OrderPriceResponseDto.fromJson(response['data']['message']);
  }
}
