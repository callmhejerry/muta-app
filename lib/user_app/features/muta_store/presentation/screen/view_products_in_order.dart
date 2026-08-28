import 'package:flutter/material.dart';
import 'package:muta_app/user_app/features/muta_store/entities/order_entity.dart';
import 'package:muta_app/user_app/features/muta_store/presentation/widgets/order_item_card_widget.dart'
    show OrderItemCardWidget;

class ViewProductsInOrder extends StatelessWidget {
  final OrderEntity orderEntity;
  const ViewProductsInOrder({super.key, required this.orderEntity});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Order items')),
      body: GridView.builder(
        padding: EdgeInsets.symmetric(horizontal: 20),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisExtent: 304,
          mainAxisSpacing: 20,
        ),
        itemCount: orderEntity.items.length,
        itemBuilder: (context, index) {
          final product = orderEntity.items[index];
          return OrderItemCardWidget(
            orderItem: orderEntity,
            selectedProduct: product,
            useRateOrder: true,
            onTap: () {},
          );
        },
      ),
    );
  }
}
