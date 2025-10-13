import 'package:muta_app/client/app_client.dart';
import 'package:muta_app/features/muta_store/data/datasource/orders/order_endpoint.dart';

class OrderDatasource {
  final AppClient appClient;

  OrderDatasource({required this.appClient});

  Future<dynamic> createOrder({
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
        'fullname': fullname,
        'phoneNumber': phoneNumber,
        'city': city,
        'region': region,
        if (deliveryNote != null || deliveryNote!.isNotEmpty)
          'deliveryNote': deliveryNote,
      },
    };

    final response = await appClient.post(
      path: OrdersEndpoint.createOrder,
      data: data,
    );
    return response;
  }
}
