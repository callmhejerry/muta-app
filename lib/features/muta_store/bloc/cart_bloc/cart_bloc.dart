import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/features/muta_store/bloc/cart_bloc/cart_bloc_event.dart';
import 'package:muta_app/features/muta_store/bloc/cart_bloc/cart_bloc_state.dart';
import 'package:muta_app/features/muta_store/data/respository/cart_repository.dart';
import 'package:muta_app/features/muta_store/entities/cart_item_entity.dart';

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

  void _onAddToCart(AddToCart event, Emitter<CartState> emit) {
    try {
      final cartItemId = CartItemEntity.generateCartItemId(
        event.product.id,
        event.selectedColor,
        event.selectedSize,
      );

      final existingItemIndex = _cartItems.indexWhere(
        (item) => item.id == cartItemId,
      );

      if (existingItemIndex >= 0) {
        // Update existing item quantity
        final existingItem = _cartItems[existingItemIndex];
        _cartItems[existingItemIndex] = existingItem.copyWith(
          quantity: existingItem.quantity + event.quantity,
        );
      } else {
        // Add new item to cart
        final newItem = CartItemEntity(
          id: cartItemId,
          product: event.product,
          selectedColor: event.selectedColor,
          selectedSize: event.selectedSize,
          quantity: event.quantity,
        );
        _cartItems.add(newItem);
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

  void _onRemoveFromCart(RemoveFromCart event, Emitter<CartState> emit) {
    try {
      _cartItems.removeWhere((item) => item.id == event.cartItemId);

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
          message: 'Failed to remove item from cart',
          items: List.from(_cartItems),
          totalAmount: _calculateTotalAmount(),
          totalItems: _calculateTotalItems(),
        ),
      );
    }
  }

  void _onUpdateCartItemQuantity(
    UpdateCartItemQuantity event,
    Emitter<CartState> emit,
  ) {
    try {
      if (event.quantity <= 0) {
        add(RemoveFromCart(event.cartItemId));
        return;
      }

      final itemIndex = _cartItems.indexWhere(
        (item) => item.id == event.cartItemId,
      );
      if (itemIndex >= 0) {
        _cartItems[itemIndex] = _cartItems[itemIndex].copyWith(
          quantity: event.quantity,
        );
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
    return _cartItems.fold(0.0, (total, item) => total + item.totalPrice);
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
  int getProductVariantQuantity(String productId, String? color, String? size) {
    try {
      final cartItemId = CartItemEntity.generateCartItemId(
        productId,
        color,
        size,
      );
      final item = _cartItems.firstWhere((item) => item.id == cartItemId);
      return item.quantity;
    } catch (e) {
      return 0;
    }
  }

  // Check if product is in cart
  bool isProductInCart(String productId) {
    return _cartItems.any((item) => item.product.id == productId);
  }
}
