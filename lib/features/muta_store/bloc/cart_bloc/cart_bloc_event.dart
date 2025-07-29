import 'package:muta_app/features/muta_store/entities/product_entity.dart';

sealed class CartEvent {}

class AddToCart extends CartEvent {
  final ProductEntity product;
  final String? selectedColor;
  final String? selectedSize;
  final int quantity;

  AddToCart({
    required this.product,
    this.selectedColor,
    this.selectedSize,
    this.quantity = 1,
  });
}

class RemoveFromCart extends CartEvent {
  final String cartItemId;

  RemoveFromCart(this.cartItemId);
}

class UpdateCartItemQuantity extends CartEvent {
  final String cartItemId;
  final int quantity;

  UpdateCartItemQuantity({required this.cartItemId, required this.quantity});
}

class ClearCart extends CartEvent {}

class LoadCart extends CartEvent {}

class ResetCart extends CartEvent {}
