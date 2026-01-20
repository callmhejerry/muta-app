import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/features/muta_store/bloc/checkout_bloc/checkout_bloc.dart';
import 'package:muta_app/features/muta_store/bloc/product_category_bloc/product_category_bloc.dart';
import 'package:muta_app/features/muta_store/bloc/search_product_bloc/search_product_bloc.dart';
import 'package:muta_app/features/muta_store/entities/product_entity.dart';
import 'package:muta_app/features/muta_store/presentation/screen/cart_screen.dart';
import 'package:muta_app/features/muta_store/presentation/screen/favorite_screen.dart';
import 'package:muta_app/features/muta_store/presentation/screen/muta_store_screen.dart';
import 'package:muta_app/features/muta_store/presentation/screen/order_history_screen.dart';
import 'package:muta_app/features/muta_store/presentation/screen/payment_confirmed_screen.dart';
import 'package:muta_app/features/muta_store/presentation/screen/product_categories_screen.dart';
import 'package:muta_app/features/muta_store/presentation/screen/product_screen.dart';
import 'package:muta_app/features/muta_store/presentation/screen/search_product_screen.dart';
import 'package:muta_app/features/muta_store/presentation/screen/select_payment_screen.dart';
import 'package:muta_app/locator.dart';

abstract class MutaStoreRoutes {
  static final routes = [
    GoRoute(
      path: MutaStoreScreen.path,
      name: MutaStoreScreen.name,
      builder: (context, state) {
        return MutaStoreScreen();
      },
      routes: [
        GoRoute(
          path: SearchProductScreen.path,
          name: SearchProductScreen.name,
          builder: (context, state) {
            return BlocProvider(
              create: (context) => SearchProductBloc(productRepository: sl()),
              child: SearchProductScreen(),
            );
          },
        ),
        GoRoute(
          path: ProductCategoriesScreen.path,
          name: ProductCategoriesScreen.name,
          builder: (context, state) {
            final String categoryName =
                state.uri.queryParameters['categoryName']!;
            final String categoryId = state.uri.queryParameters['categoryId']!;
            return BlocProvider(
              create: (context) => ProductCategoryBloc(productRepository: sl()),
              child: ProductCategoriesScreen(
                categoryId: categoryId,
                categoryName: categoryName,
              ),
            );
          },
        ),
        GoRoute(
          path: FavoriteProductScreen.path,
          name: FavoriteProductScreen.name,
          builder: (context, state) {
            return FavoriteProductScreen();
          },
        ),
        GoRoute(
          path: CartScreen.path,
          name: CartScreen.name,
          builder: (context, state) {
            return CartScreen();
          },
        ),
        GoRoute(
          path: OrderHistoryScreen.path,
          name: OrderHistoryScreen.name,
          builder: (context, state) {
            return OrderHistoryScreen();
          },
        ),
        GoRoute(
          path: PaymentConfirmedScreen.path,
          name: PaymentConfirmedScreen.name,
          builder: (context, state) {
            final String amount = state.uri.queryParameters['amount']!;
            return PaymentConfirmedScreen(amount: amount);
          },
        ),
        GoRoute(
          path: SelectPaymentScreen.path,
          name: SelectPaymentScreen.name,
          builder: (context, state) {
            final int totalItems = int.parse(
              state.uri.queryParameters['totalItems']!,
            );
            final num amount = num.parse(state.uri.queryParameters['amount']!);

            return BlocProvider(
              create: (context) => CheckoutBloc(repository: sl()),
              child: SelectPaymentScreen(
                amount: amount,
                totalItems: totalItems,
              ),
            );
          },
        ),
      ],
    ),
    GoRoute(
      path: ProductScreen.path,
      name: ProductScreen.name,
      builder: (context, state) {
        final product = state.extra as Map<String, dynamic>;
        return ProductScreen(product: ProductEntity.fromJson(product));
      },
    ),
  ];
}
