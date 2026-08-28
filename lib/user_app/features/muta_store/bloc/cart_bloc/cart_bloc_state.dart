import 'package:muta_app/user_app/features/muta_store/entities/cart_item_entity.dart';

sealed class CartState {
  final List<CartItemEntity> items;
  final double totalAmount;
  final bool hasMore;
  final int totalItems;

  CartState({
    required this.items,
    required this.totalAmount,
    required this.totalItems,

    this.hasMore = false,
  });
}

class CartInitial extends CartState {
  CartInitial() : super(items: [], totalAmount: 0.0, totalItems: 0);
}

class CartLoading extends CartState {
  CartLoading({
    required super.items,
    required super.totalAmount,
    required super.totalItems,
  });
}

class CartLoaded extends CartState {
  CartLoaded({
    required super.items,
    required super.totalAmount,
    required super.totalItems,
  });
}

class CartError extends CartState {
  final String message;

  CartError({
    required this.message,
    required super.items,
    required super.totalAmount,
    required super.totalItems,
  });
}
