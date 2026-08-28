import 'package:muta_app/core/enums/sort_order.dart';
import 'package:muta_app/user_app/features/muta_store/entities/product_details_entity.dart';
import 'package:muta_app/user_app/features/muta_store/entities/product_entity.dart';

sealed class CartEvent {}

class AddToCart extends CartEvent {
  final ProductVariantEntity productVariantEntity;
  final ProductEntity productEntity;
  final int quantity;

  AddToCart({
    required this.productVariantEntity,
    required this.productEntity,
    this.quantity = 1,
  });
}

class RemoveFromCart extends CartEvent {
  final ProductVariantEntity productVariantEntity;
  final bool updateBackend;

  RemoveFromCart(this.productVariantEntity, this.updateBackend);
}

class UpdateCartItemQuantity extends CartEvent {
  final ProductVariantEntity productVariantEntity;
  final bool updateBackend;
  final int quantity;

  UpdateCartItemQuantity({
    required this.productVariantEntity,
    required this.updateBackend,
    required this.quantity,
  });
}

class CartBlocEventSortCartItemsByPrice extends CartEvent {
  final SortOrder sortOrder;

  CartBlocEventSortCartItemsByPrice({required this.sortOrder});
}

class CartBlocEventSortCartItemByRating extends CartEvent {
  final SortOrder sortOrder;
  CartBlocEventSortCartItemByRating({required this.sortOrder});
}

class ClearCart extends CartEvent {}

class LoadCart extends CartEvent {}

class ResetCart extends CartEvent {}
