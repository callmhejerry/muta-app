import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../coach_app/routes/coach_app_routes.dart';
import '../../../../locator.dart';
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

const coachMutaStoreRoute = TypedGoRoute<CoachMutaStoreRoute>(
  path: '/coach/muta-store',
  routes: [
    TypedGoRoute<CoachSearchProductRoute>(path: 'search-product'),
    TypedGoRoute<CoachProductCategoriesRoute>(path: 'product-categories'),
    TypedGoRoute<CoachFavoriteProductRoute>(path: 'favorite-product'),
    TypedGoRoute<CoachProductRoute>(path: 'product'),
    TypedGoRoute<CoachCartRoute>(path: 'cart'),
    TypedGoRoute<CoachOrderHistoryRoute>(path: 'order-history'),
    TypedGoRoute<CoachPaymentConfirmedRoute>(path: 'payment-confirmed'),
    TypedGoRoute<CoachSelectPaymentRoute>(path: 'select-payment'),
  ],
);

class CoachProductRoute extends GoRouteData with $CoachProductRoute {
  const CoachProductRoute({required this.$extra});
  final Map<String, dynamic>? $extra;
  static final $parentNavigatorKey = coachAppNavigatorKey;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return ProductScreen(product: ProductEntity.fromJson($extra ?? {}));
  }
}

class CoachMutaStoreRoute extends GoRouteData with $CoachMutaStoreRoute {
  const CoachMutaStoreRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => MutaStoreScreen();
}

class CoachSearchProductRoute extends GoRouteData
    with $CoachSearchProductRoute {
  static final $parentNavigatorKey = coachAppNavigatorKey;
  const CoachSearchProductRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => SearchProductBloc(productRepository: sl()),
      child: SearchProductScreen(),
    );
  }
}

class CoachProductCategoriesRoute extends GoRouteData
    with $CoachProductCategoriesRoute {
  const CoachProductCategoriesRoute({
    required this.categoryName,
    required this.categoryId,
  });
  final String categoryName;
  final String categoryId;
  static final $parentNavigatorKey = coachAppNavigatorKey;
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

class CoachFavoriteProductRoute extends GoRouteData
    with $CoachFavoriteProductRoute {
  const CoachFavoriteProductRoute();
  static final $parentNavigatorKey = coachAppNavigatorKey;
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      FavoriteProductScreen();
}

class CoachCartRoute extends GoRouteData with $CoachCartRoute {
  const CoachCartRoute();
  static final $parentNavigatorKey = coachAppNavigatorKey;
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider<CurrentOrderPriceBloc>(
      create: (context) => CurrentOrderPriceBloc(ordersRepository: sl()),
      child: CartScreen(),
    );
  }
}

class CoachOrderHistoryRoute extends GoRouteData with $CoachOrderHistoryRoute {
  const CoachOrderHistoryRoute();
  static final $parentNavigatorKey = coachAppNavigatorKey;
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      OrderHistoryScreen();
}

class CoachPaymentConfirmedRoute extends GoRouteData
    with $CoachPaymentConfirmedRoute {
  const CoachPaymentConfirmedRoute({required this.amount});
  final String amount;
  static final $parentNavigatorKey = coachAppNavigatorKey;
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      PaymentConfirmedScreen(amount: amount);
}

class CoachSelectPaymentRoute extends GoRouteData
    with $CoachSelectPaymentRoute {
  const CoachSelectPaymentRoute({
    required this.totalItems,
    required this.amount,
    required this.deliveryFee,
    this.orderId,
  });
  static final $parentNavigatorKey = coachAppNavigatorKey;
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
        deliveryFee: deliveryFee,
        totalItems: totalItems,
      ),
    );
  }
}
