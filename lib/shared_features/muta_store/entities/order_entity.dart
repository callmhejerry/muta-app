import 'package:muta_app/shared_features/muta_store/entities/order_status.dart';
import 'package:muta_app/shared_features/muta_store/entities/product_entity.dart';

class OrderEntity {
  final String id;
  final List<OrderItemEntity> items;
  final OrderStatus status;
  final DateTime dateOrdered;
  final DateTime paymentDate;
  final double totalAmount;
  final int totalItems;
  final String paymentMethod;
  final String? paymentStatus;
  final String? paymentReference;
  final int quantity;
  final double deliveryFee;

  /// The customer's rating for this delivered order (null = not rated yet).
  final int? myRating;

  OrderEntity({
    this.myRating,
    required this.id,
    required this.dateOrdered,
    required this.paymentReference,
    required this.deliveryFee,
    required this.paymentMethod,
    required this.quantity,
    required this.totalAmount,
    required this.totalItems,
    required this.paymentDate,
    required this.items,
    required this.status,
    required this.paymentStatus,
  });

  static OrderEntity sample = OrderEntity(
    id: "",
    deliveryFee: 1000,
    paymentMethod: "paystack",
    paymentStatus: 'success',
    paymentReference: '',
    quantity: 10,
    paymentDate: DateTime.now(),
    totalAmount: 100000,
    totalItems: 10,
    dateOrdered: DateTime.now(),
    items: [],
    status: OrderStatus.delivered,
  );
}

class OrderItemEntity {
  final ProductEntity productEntity;
  final int quantity;
  final double price;
  final String id;

  OrderItemEntity({
    required this.id,
    required this.price,
    required this.productEntity,
    required this.quantity,
  });
}
