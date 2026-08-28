import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/enums/sort_order.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/user_app/features/muta_store/bloc/cart_bloc/cart_bloc_event.dart';
import 'package:muta_app/user_app/features/muta_store/bloc/cart_bloc/cart_bloc_state.dart';
import 'package:muta_app/user_app/features/muta_store/data/respository/cart_repository.dart';
import 'package:muta_app/user_app/features/muta_store/entities/cart_item_entity.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  final CartRepository cartRepository;

  List<CartItemEntity> _cartItems = [];

  CartBloc({required this.cartRepository}) : super(CartInitial()) {
    on<LoadCart>(_onLoadCart);
    on<AddToCart>(_onAddToCart);
    on<RemoveFromCart>(_onRemoveFromCart);
    on<UpdateCartItemQuantity>(_onUpdateCartItemQuantity);
    on<ClearCart>(_onClearCart);
    on<ResetCart>((event, emit) {
      _cartItems.clear();
      emit(CartInitial());
    });
    on<CartBlocEventSortCartItemByRating>(_sortOrderByRating);
    on<CartBlocEventSortCartItemsByPrice>(_sortOrderByPrice);
  }

  Future<void> _onLoadCart(LoadCart event, Emitter<CartState> emit) async {
    if (state is CartLoading) return;

    try {
      emit(
        CartLoading(
          items: state.items,
          totalAmount: state.totalAmount,
          totalItems: state.totalItems,
        ),
      );
      final cartItems = await cartRepository.getCartItems();
      _cartItems = cartItems;

      emit(
        CartLoaded(
          items: List.from(_cartItems),
          totalAmount: _calculateTotalAmount(),
          totalItems: _calculateTotalItems(),
        ),
      );
    } catch (e) {
      emit(
        CartError(
          message: e.toString(),
          items: state.items,
          totalAmount: state.totalAmount,
          totalItems: state.totalItems,
        ),
      );
    }
  }

  Future _onAddToCart(AddToCart event, Emitter<CartState> emit) async {
    try {
      final cartItem = event.productVariantEntity;

      final existingItemIndex = _cartItems.indexWhere(
        (item) => item.variantEntity == cartItem,
      );

      if (existingItemIndex >= 0) {
        // Update existing item quantity
        final existingItem = _cartItems[existingItemIndex];
        final quantityToUpdateWith = existingItem.quantity + event.quantity;

        if (quantityToUpdateWith > cartItem.stock) {
          showInfoMessage(
            "You cant't add more than the available stock",
            title: "Out of stock",
          );
          return;
        }

        _cartItems[existingItemIndex] = existingItem.copyWith(
          quantity: quantityToUpdateWith,
        );
        // update backend
        _updateItemsOnRemoteCart(
          cartItem: existingItem,
          previousQuantity: existingItem.quantity,
          quantity: quantityToUpdateWith,
        );
      } else {
        // Add new item to cart
        final newItem = CartItemEntity(
          variantEntity: event.productVariantEntity,
          product: event.productEntity,
        );
        _cartItems.add(newItem);

        _addItemsToRemoteCart(cartItem: newItem, quantity: event.quantity);
      }

      emit(
        CartLoaded(
          items: List.from(_cartItems),
          totalAmount: _calculateTotalAmount(),
          totalItems: _calculateTotalItems(),
        ),
      );
    } catch (e) {
      emit(
        CartError(
          message: 'Failed to add item to cart',
          items: List.from(_cartItems),
          totalAmount: _calculateTotalAmount(),
          totalItems: _calculateTotalItems(),
        ),
      );
    }
  }

  Future<void> _updateItemsOnRemoteCart({
    required CartItemEntity cartItem,
    required int previousQuantity,
    required int quantity,
  }) async {
    try {
      await cartRepository.updateCartItem(
        productId: cartItem.product.id,
        quantity: quantity,
        variantId: cartItem.variantEntity.id,
      );
    } catch (e, stackTrace) {
      showErrorMessage(
        e.toString(),
        title: "Opps something happened",
        error: e,
        stackTrace: stackTrace,
      );
      add(
        UpdateCartItemQuantity(
          productVariantEntity: cartItem.variantEntity,
          quantity: previousQuantity,
          updateBackend: false,
        ),
      );
    }
  }

  Future<void> _addItemsToRemoteCart({
    required CartItemEntity cartItem,
    required int quantity,
  }) async {
    try {
      await cartRepository.addItemToCart(
        productId: cartItem.product.id,
        quantity: quantity,
        variantId: cartItem.variantEntity.id,
      );
    } catch (e, stackTrace) {
      showErrorMessage(
        "Failed to add items to cart. please try again",
        title: "Opps something happened",
        error: e,
        stackTrace: stackTrace,
      );
      add(RemoveFromCart(cartItem.variantEntity, false));
    }
  }

  Future<void> _onRemoveFromCart(
    RemoveFromCart event,
    Emitter<CartState> emit,
  ) async {
    CartItemEntity? itemToRemove;

    try {
      itemToRemove = _cartItems.firstWhere(
        (ct) => ct.variantEntity.id == event.productVariantEntity.id,
      );
      _cartItems.removeWhere(
        (item) => item.variantEntity == event.productVariantEntity,
      );

      emit(
        CartLoaded(
          items: List.from(_cartItems),
          totalAmount: _calculateTotalAmount(),
          totalItems: _calculateTotalItems(),
        ),
      );
      if (event.updateBackend) {
        await cartRepository.removeItemFromCart(
          productId: itemToRemove.product.id,
          variantId: itemToRemove.variantEntity.id,
        );
      }
    } catch (e) {
      if (itemToRemove != null) {
        _cartItems.add(itemToRemove);
      }
      emit(
        CartError(
          message: 'Failed to remove item from cart',
          items: List.from(_cartItems),
          totalAmount: _calculateTotalAmount(),
          totalItems: _calculateTotalItems(),
        ),
      );
    }
  }

  Future<void> _onUpdateCartItemQuantity(
    UpdateCartItemQuantity event,
    Emitter<CartState> emit,
  ) async {
    try {
      if (event.quantity <= 0) {
        add(RemoveFromCart(event.productVariantEntity, event.updateBackend));
        return;
      }

      final itemIndex = _cartItems.indexWhere(
        (item) => item.variantEntity == event.productVariantEntity,
      );

      if (event.quantity > event.productVariantEntity.stock) {
        showInfoMessage(
          "You cant't add more than the available stock",
          title: "Out of stock",
        );
        return;
      }

      final previousQuantity = _cartItems[itemIndex].quantity;

      if (itemIndex >= 0) {
        _cartItems[itemIndex] = _cartItems[itemIndex].copyWith(
          quantity: event.quantity.clamp(0, event.productVariantEntity.stock),
        );
      }

      emit(
        CartLoaded(
          items: List.from(_cartItems),
          totalAmount: _calculateTotalAmount(),
          totalItems: _calculateTotalItems(),
        ),
      );
      if (event.updateBackend) {
        await _updateItemsOnRemoteCart(
          cartItem: _cartItems[itemIndex],
          previousQuantity: previousQuantity,
          quantity: event.quantity.clamp(0, event.productVariantEntity.stock),
        );
      }
    } catch (e) {
      emit(
        CartError(
          message: 'Failed to update item quantity',
          items: List.from(_cartItems),
          totalAmount: _calculateTotalAmount(),
          totalItems: _calculateTotalItems(),
        ),
      );
    }
  }

  void _onClearCart(ClearCart event, Emitter<CartState> emit) {
    _cartItems.clear();
    emit(CartLoaded(items: [], totalAmount: 0.0, totalItems: 0));
  }

  double _calculateTotalAmount() {
    return _cartItems.fold(
      0.0,
      (total, item) => total + (item.variantEntity.price * item.quantity),
    );
  }

  int _calculateTotalItems() {
    return _cartItems.fold(0, (total, item) => total + item.quantity);
  }

  // Helper method to get total quantity for a specific product (across all variants)
  int getProductTotalQuantity(String productId) {
    return _cartItems
        .where((item) => item.product.id == productId)
        .fold(0, (total, item) => total + item.quantity);
  }

  // Helper method to get quantity for specific product variant
  int getProductVariantQuantity(String variantId) {
    try {
      final item = _cartItems.firstWhere(
        (item) => item.variantEntity.id == variantId,
      );
      return item.quantity;
    } catch (e) {
      return 0;
    }
  }

  // Check if product is in cart
  bool isProductInCart(String productId) {
    return _cartItems.any((item) => item.product.id == productId);
  }

  void _sortOrderByPrice(
    CartBlocEventSortCartItemsByPrice event,
    Emitter<CartState> emit,
  ) {
    _cartItems.sort((a, b) {
      if (event.sortOrder == SortOrder.asc) {
        return a.variantEntity.price.compareTo(b.variantEntity.price);
      }
      return b.variantEntity.price.compareTo(a.variantEntity.price);
    });
    emit(
      CartLoaded(
        items: List.from(_cartItems),
        totalAmount: _calculateTotalAmount(),
        totalItems: _calculateTotalItems(),
      ),
    );
  }

  void _sortOrderByRating(
    CartBlocEventSortCartItemByRating event,
    Emitter<CartState> emit,
  ) {
    _cartItems.sort((a, b) {
      if (event.sortOrder == SortOrder.asc) {
        return a.product.productDetailsEntity.ratings.compareTo(
          b.product.productDetailsEntity.ratings,
        );
      }
      return b.product.productDetailsEntity.ratings.compareTo(
        a.product.productDetailsEntity.ratings,
      );
    });
    emit(
      CartLoaded(
        items: List.from(_cartItems),
        totalAmount: _calculateTotalAmount(),
        totalItems: _calculateTotalItems(),
      ),
    );
  }
}
