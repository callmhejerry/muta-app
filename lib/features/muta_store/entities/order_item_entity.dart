import 'package:muta_app/features/muta_store/entities/order_status.dart';
import 'package:muta_app/features/muta_store/entities/product_entity.dart';

class OrderItemEntity {
  final ProductEntity productEntity;
  final OrderStatus status;
  final DateTime date;

  OrderItemEntity({
    required this.date,
    required this.productEntity,
    required this.status,
  });

  static OrderItemEntity sample = OrderItemEntity(
    date: DateTime.now(),
    productEntity: ProductEntity.sample,
    status: OrderStatus.delivered,
  );
}
