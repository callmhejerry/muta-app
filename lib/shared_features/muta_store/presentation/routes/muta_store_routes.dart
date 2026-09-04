import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../locator.dart';
import '../../../../user_app/route/user_app_route.dart';
import '../../bloc/checkout_bloc/checkout_bloc.dart';
import '../../bloc/current_order_price_bloc/current_order_price_bloc.dart';
import '../../bloc/product_category_bloc/product_category_bloc.dart';
import '../../bloc/search_product_bloc/search_product_bloc.dart';
import '../../entities/product_entity.dart';
import '../screen/cart_screen.dart';
import '../screen/favorite_screen.dart';
import '../screen/muta_store_screen.dart';
import '../screen/order_history_screen.dart';
import '../screen/payment_confirmed_screen.dart';
import '../screen/product_categories_screen.dart';
import '../screen/product_screen.dart';
import '../screen/search_product_screen.dart';
import '../screen/select_payment_screen.dart';

const userMutaStoreRoute = TypedGoRoute<MutaStoreRoute>(
  path: '/user/muta-store',
  routes: [
    TypedGoRoute<SearchProductRoute>(path: 'search-product'),
    TypedGoRoute<ProductRoute>(path: 'product-screen'),
    TypedGoRoute<ProductCategoriesRoute>(path: 'product-categories'),
    TypedGoRoute<FavoriteProductRoute>(path: 'favorite-product'),
    TypedGoRoute<CartRoute>(path: 'cart'),
    TypedGoRoute<OrderHistoryRoute>(path: 'order-history'),
    TypedGoRoute<PaymentConfirmedRoute>(path: 'payment-confirmed'),
    TypedGoRoute<SelectPaymentRoute>(path: 'select-payment'),
  ],
);

class MutaStoreRoute extends GoRouteData with $MutaStoreRoute {
  const MutaStoreRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => MutaStoreScreen();
}

class SearchProductRoute extends GoRouteData with $SearchProductRoute {
  static final $parentNavigatorKey = userAppNavigatorKey;
  const SearchProductRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => SearchProductBloc(productRepository: sl()),
      child: SearchProductScreen(),
    );
  }
}

class ProductCategoriesRoute extends GoRouteData with $ProductCategoriesRoute {
  const ProductCategoriesRoute({
    required this.categoryName,
    required this.categoryId,
  });
  final String categoryName;
  final String categoryId;

  static final $parentNavigatorKey = userAppNavigatorKey;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => ProductCategoryBloc(productRepository: sl()),
      child: ProductCategoriesScreen(
        categoryId: categoryId,
        categoryName: categoryName,
      ),
    );
  }
}

class FavoriteProductRoute extends GoRouteData with $FavoriteProductRoute {
  static final $parentNavigatorKey = userAppNavigatorKey;
  const FavoriteProductRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      FavoriteProductScreen();
}

class CartRoute extends GoRouteData with $CartRoute {
  static final $parentNavigatorKey = userAppNavigatorKey;
  const CartRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider<CurrentOrderPriceBloc>(
      create: (context) => CurrentOrderPriceBloc(ordersRepository: sl()),
      child: CartScreen(),
    );
  }
}

class ProductRoute extends GoRouteData with $ProductRoute {
  const ProductRoute({required this.$extra});
  final Map<String, dynamic>? $extra;
  static final $parentNavigatorKey = userAppNavigatorKey;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return ProductScreen(product: ProductEntity.fromJson($extra ?? {}));
  }
}

class OrderHistoryRoute extends GoRouteData with $OrderHistoryRoute {
  const OrderHistoryRoute();
  static final $parentNavigatorKey = userAppNavigatorKey;
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      OrderHistoryScreen();
}

class PaymentConfirmedRoute extends GoRouteData with $PaymentConfirmedRoute {
  static final $parentNavigatorKey = userAppNavigatorKey;
  const PaymentConfirmedRoute({required this.amount});
  final String amount;
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      PaymentConfirmedScreen(amount: amount);
}

class SelectPaymentRoute extends GoRouteData with $SelectPaymentRoute {
  static final $parentNavigatorKey = userAppNavigatorKey;
  const SelectPaymentRoute({
    required this.totalItems,
    required this.amount,
    required this.deliveryFee,
    this.orderId,
  });

  final int totalItems;
  final num amount;
  final num deliveryFee;
  final String? orderId;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) =>
          CheckoutBloc(repository: sl(), deliveryAddressLocalDatasource: sl()),
      lazy: false,
      child: SelectPaymentScreen(
        orderId: orderId,
        amount: amount,
        totalItems: totalItems,
        deliveryFee: deliveryFee,
      ),
    );
  }
}
