import 'package:muta_app/features/muta_store/data/datasource/orders/order_datasource.dart';

class OrdersRepository {
  final OrderDatasource datasource;

  OrdersRepository({required this.datasource});

  Future<void> createOrder({
    required String paymentMethod,
    required String fullName,
    required String address,
    required String phoneNumber,
    required String city,
    required String region,
  }) async {
    await datasource.createOrder(
      paymentMethod: paymentMethod,
      fullname: fullName,
      address: address,
      phoneNumber: phoneNumber,
      region: region,
      city: city,
    );
  }
}
