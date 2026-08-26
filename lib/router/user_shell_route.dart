import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/features/authentication/presentation/screens/welcome_screen.dart';
import 'package:muta_app/features/diet/presentation/screens/diet_screen.dart';
import 'package:muta_app/features/forum/presentation/screens/forum_screen.dart';
import 'package:muta_app/features/home/user_app_shell.dart';
import 'package:muta_app/features/home/presentation/screens/home_screen.dart';
import 'package:muta_app/features/muta_store/bloc/current_order_price_bloc/current_order_price_bloc.dart';
import 'package:muta_app/features/subscription/bloc/get_subscription_bloc/get_subscription_bloc.dart';
import 'package:muta_app/features/subscription/presentation/screens/gift_subscription_screen.dart';
import 'package:muta_app/features/subscription/presentation/screens/select_plan_screen.dart';
import 'package:muta_app/features/onboarding/presentation/screens/getting_started_screen.dart';
import 'package:muta_app/features/user_profile/model/repository/user_repository.dart';
import 'package:muta_app/features/workout_plans/presentation/screen/workout_plans_screen.dart';
import 'package:muta_app/locator.dart';
import 'package:muta_app/router/router.dart';
import 'package:muta_app/features/muta_store/bloc/checkout_bloc/checkout_bloc.dart';
import 'package:muta_app/features/muta_store/bloc/product_category_bloc/product_category_bloc.dart';
import 'package:muta_app/features/muta_store/bloc/search_product_bloc/search_product_bloc.dart';
import 'package:muta_app/features/muta_store/presentation/screen/cart_screen.dart';
import 'package:muta_app/features/muta_store/presentation/screen/favorite_screen.dart';
import 'package:muta_app/features/muta_store/presentation/screen/muta_store_screen.dart';
import 'package:muta_app/features/muta_store/presentation/screen/order_history_screen.dart';
import 'package:muta_app/features/muta_store/presentation/screen/payment_confirmed_screen.dart';
import 'package:muta_app/features/muta_store/presentation/screen/product_categories_screen.dart';
import 'package:muta_app/features/muta_store/presentation/screen/search_product_screen.dart';
import 'package:muta_app/features/muta_store/presentation/screen/select_payment_screen.dart';

import '../features/muta_store/entities/product_entity.dart';
import '../features/muta_store/presentation/screen/product_screen.dart';

abstract class UserShellRoute {
  static final route = ShellRoute(
    parentNavigatorKey: AppRouter.rootNavigatorKey,
    builder: (context, state, child) {
      return UserAppShell(child: child);
    },
    routes: [
      GoRoute(
        redirect: (context, state) {
          final userRepository = sl.get<UserRepository>();
          final user = userRepository.user;
          if (user == null) {
            return WelcomeScreen.path;
          }
          if (!user.isRegistrationComplete) {
            return GettingStartedScreen.path;
          }
          return null;
        },
        path: HomeScreen.path,
        name: HomeScreen.name,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        redirect: (context, state) {
          return null;
        },
        path: DietScreen.path,
        name: DietScreen.name,
        builder: (context, state) => const DietScreen(),
      ),
      GoRoute(
        redirect: (context, state) {
          return null;
        },
        path: WorkoutPlansScreen.path,
        name: WorkoutPlansScreen.name,
        builder: (context, state) => const WorkoutPlansScreen(),
        routes: [],
      ),
      GoRoute(
        redirect: (context, state) {
          return null;
        },
        path: ForumScreen.path,
        name: ForumScreen.name,
        builder: (context, state) => const ForumScreen(),
      ),

      GoRoute(
        path: MutaStoreScreen.path,
        name: MutaStoreScreen.name,
        builder: (context, state) {
          return MutaStoreScreen();
        },
        routes: [
          GoRoute(
            parentNavigatorKey: AppRouter.rootNavigatorKey,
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
            parentNavigatorKey: AppRouter.rootNavigatorKey,
            path: ProductScreen.path,
            name: ProductScreen.name,
            builder: (context, state) {
              final product = state.extra as Map<String, dynamic>;
              return ProductScreen(product: ProductEntity.fromJson(product));
            },
          ),
          GoRoute(
            parentNavigatorKey: AppRouter.rootNavigatorKey,
            path: ProductCategoriesScreen.path,
            name: ProductCategoriesScreen.name,
            builder: (context, state) {
              final String categoryName =
                  state.uri.queryParameters['categoryName']!;
              final String categoryId =
                  state.uri.queryParameters['categoryId']!;
              return BlocProvider(
                create: (context) =>
                    ProductCategoryBloc(productRepository: sl()),
                child: ProductCategoriesScreen(
                  categoryId: categoryId,
                  categoryName: categoryName,
                ),
              );
            },
          ),
          GoRoute(
            parentNavigatorKey: AppRouter.rootNavigatorKey,
            path: FavoriteProductScreen.path,
            name: FavoriteProductScreen.name,
            builder: (context, state) {
              return FavoriteProductScreen();
            },
          ),
          GoRoute(
            parentNavigatorKey: AppRouter.rootNavigatorKey,
            path: CartScreen.path,
            name: CartScreen.name,
            builder: (context, state) {
              return BlocProvider<CurrentOrderPriceBloc>(
                create: (context) =>
                    CurrentOrderPriceBloc(ordersRepository: sl()),
                child: CartScreen(),
              );
            },
          ),
          GoRoute(
            parentNavigatorKey: AppRouter.rootNavigatorKey,
            path: OrderHistoryScreen.path,
            name: OrderHistoryScreen.name,
            builder: (context, state) {
              return OrderHistoryScreen();
            },
          ),
          GoRoute(
            parentNavigatorKey: AppRouter.rootNavigatorKey,
            path: PaymentConfirmedScreen.path,
            name: PaymentConfirmedScreen.name,
            builder: (context, state) {
              final String amount = state.uri.queryParameters['amount']!;
              return PaymentConfirmedScreen(amount: amount);
            },
          ),
          GoRoute(
            parentNavigatorKey: AppRouter.rootNavigatorKey,
            path: SelectPaymentScreen.path,
            name: SelectPaymentScreen.name,
            builder: (context, state) {
              final int totalItems = int.parse(
                state.uri.queryParameters['totalItems']!,
              );
              final num amount = num.parse(
                state.uri.queryParameters['amount']!,
              );

              final num deliveryFee = num.parse(
                state.uri.queryParameters['deliveryFee']!,
              );

              return BlocProvider(
                create: (context) => CheckoutBloc(
                  repository: sl(),
                  deliveryAddressLocalDatasource: sl(),
                ),
                lazy: false,
                child: SelectPaymentScreen(
                  orderId: state.uri.queryParameters['orderId'],
                  amount: amount,
                  totalItems: totalItems,
                  deliveryFee: deliveryFee,
                ),
              );
            },
          ),
        ],
      ),

      GoRoute(
        redirect: (context, state) {
          return null;
        },
        path: GiftSubscriptionScreen.path,
        name: GiftSubscriptionScreen.name,
        builder: (context, state) => const GiftSubscriptionScreen(),
        routes: [
          GoRoute(
            parentNavigatorKey: AppRouter.rootNavigatorKey,
            path: SelectPlanScreen.path,
            name: SelectPlanScreen.name,
            builder: (context, state) {
              final email = state.uri.queryParameters['email'];

              final phoneNumber = state.uri.queryParameters['phoneNumber'];
              final recipientName = state.uri.queryParameters['recipientName'];
              final isGift = state.uri.queryParameters['isGift'] == "true";

              return BlocProvider(
                create: (context) =>
                    GetSubscriptionBloc(subscriptionRepository: sl()),
                child: SelectPlanScreen(
                  email: email!,
                  isGift: isGift,
                  phoneNumber: phoneNumber,
                  recipientName: recipientName,
                ),
              );
            },
          ),
        ],
      ),
    ],
  );
}
