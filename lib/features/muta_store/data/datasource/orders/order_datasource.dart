import 'package:muta_app/client/app_client.dart';
import 'package:muta_app/features/muta_store/data/datasource/orders/order_endpoint.dart';
import 'package:muta_app/features/muta_store/data/dto/place_order_response_dto.dart';

class OrderDatasource {
  final AppClient appClient;

  OrderDatasource({required this.appClient});

  Future<PlaceOrderResponseDto> createOrder({
    required String paymentMethod,
    required String fullname,
    required String address,
    required String phoneNumber,
    required String region,
    required String city,
    String? deliveryNote,
  }) async {
    final data = {
      'paymentMethod': paymentMethod,
      'shippingAddress': {
        'address': address,
        'fullName': fullname,
        'phoneNumber': phoneNumber,
        'city': city,
        'region': region,
        'deliveryNote': deliveryNote,
      },
    };

    final response = await appClient.post(
      path: OrdersEndpoint.createOrder,
      data: data,
    );
    return PlaceOrderResponseDto.fromJson(response['data']['order']);
  }
}
