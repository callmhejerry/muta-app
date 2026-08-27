
import 'package:muta_app/features/chats/presentation/screens/chat_list_screen.dart';
import 'package:muta_app/features/chats/presentation/screens/chat_screen.dart';
import 'package:muta_app/features/calls/presentation/screens/voice_call_screen.dart';
import 'package:muta_app/features/calls/presentation/screens/video_call_screen.dart';
import 'package:muta_app/features/calls/presentation/screens/call_history_screen.dart';
import 'package:muta_app/features/calls/bloc/call_history_bloc/call_history_bloc.dart';
import 'package:muta_app/features/coach/presentation/screens/coach_profile_screen.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/features/diet/presentation/screens/diet_screen.dart';
import 'package:muta_app/features/forum/presentation/screens/forum_screen.dart';
import 'package:muta_app/features/home/user_app_shell.dart';
import 'package:muta_app/features/home/presentation/screens/home_screen.dart';
import 'package:muta_app/features/muta_store/bloc/current_order_price_bloc/current_order_price_bloc.dart';
import 'package:muta_app/features/subscription/bloc/get_subscription_bloc/get_subscription_bloc.dart';
import 'package:muta_app/features/subscription/presentation/screens/gift_subscription_screen.dart';
import 'package:muta_app/features/subscription/presentation/screens/select_plan_screen.dart';
import 'package:muta_app/features/workout_plans/presentation/screen/workout_plans_screen.dart';
import 'package:muta_app/locator.dart';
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

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/shared/bloc_providers.dart';

part 'user_shell_route.g.dart';

final GlobalKey<NavigatorState> userShellNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'userShell');

@TypedShellRoute<UserShellRouteData>(
  routes: [
    TypedGoRoute<HomeRoute>(path: '/home'),
    TypedGoRoute<DietRoute>(path: '/diet-screen'),
    TypedGoRoute<UserCoachProfileRoute>(path: '/coach-profile'),
    TypedGoRoute<UserChatListRoute>(path: '/chat-list'),
    TypedGoRoute<UserChatRoute>(path: '/chat'),
    TypedGoRoute<UserVoiceCallRoute>(path: '/voice-call'),
    TypedGoRoute<UserVideoCallRoute>(path: '/video-call'),
    TypedGoRoute<UserCallHistoryRoute>(path: '/call-history'),

    TypedGoRoute<WorkoutPlansRoute>(path: '/workout-plan'),
    TypedGoRoute<ForumRoute>(path: '/forum'),
    TypedGoRoute<MutaStoreRoute>(
      path: '/muta-store',
      routes: [
        TypedGoRoute<SearchProductRoute>(path: 'search-product'),
        TypedGoRoute<ProductRoute>(path: 'product-screen'),
        TypedGoRoute<ProductCategoriesRoute>(path: 'product-categories'),
        TypedGoRoute<FavoriteProductRoute>(path: 'favorite-product'),
        TypedGoRoute<CartRoute>(path: 'cart'),
        TypedGoRoute<OrderHistoryRoute>(path: 'order-history'),
        TypedGoRoute<PaymentConfirmedRoute>(path: 'payment-confirmed'),
        TypedGoRoute<SelectPaymentRoute>(path: 'select-payment'),
      ]
    ),
    TypedGoRoute<GiftSubscriptionRoute>(
      path: '/gift-subcription',
      routes: [
        TypedGoRoute<SelectPlanRoute>(path: 'select-plan'),
      ]
    ),
  ]
)
class UserShellRouteData extends ShellRouteData {
  const UserShellRouteData();
  static final GlobalKey<NavigatorState> $navigatorKey = userShellNavigatorKey;
  
  @override
  Widget builder(BuildContext context, GoRouterState state, Widget navigator) {
    return MultiBlocProvider(
      providers: [
        ...sharedBlocProviders,
        ...userBlocProviders,
      ],
      child: UserAppShell(child: navigator),
    );
  }
}

class HomeRoute extends GoRouteData with $HomeRoute {
  const HomeRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => const HomeScreen();
}

class DietRoute extends GoRouteData with $DietRoute {
  const DietRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => const DietScreen();
}

class WorkoutPlansRoute extends GoRouteData with $WorkoutPlansRoute {
  const WorkoutPlansRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => const WorkoutPlansScreen();
}

class ForumRoute extends GoRouteData with $ForumRoute {
  const ForumRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => const ForumScreen();
}

class MutaStoreRoute extends GoRouteData with $MutaStoreRoute {
  const MutaStoreRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => MutaStoreScreen();
}

class SearchProductRoute extends GoRouteData with $SearchProductRoute {
  const SearchProductRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => SearchProductBloc(productRepository: sl()),
      child: SearchProductScreen(),
    );
  }
}

class ProductRoute extends GoRouteData with $ProductRoute {
  const ProductRoute({required this.$extra});
  final Map<String, dynamic>? $extra;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return ProductScreen(product: ProductEntity.fromJson($extra ?? {}));
  }
}

class ProductCategoriesRoute extends GoRouteData with $ProductCategoriesRoute {
  const ProductCategoriesRoute({required this.categoryName, required this.categoryId});
  final String categoryName;
  final String categoryId;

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
  const FavoriteProductRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => FavoriteProductScreen();
}

class CartRoute extends GoRouteData with $CartRoute {
  const CartRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider<CurrentOrderPriceBloc>(
      create: (context) => CurrentOrderPriceBloc(ordersRepository: sl()),
      child: CartScreen(),
    );
  }
}

class OrderHistoryRoute extends GoRouteData with $OrderHistoryRoute {
  const OrderHistoryRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => OrderHistoryScreen();
}

class PaymentConfirmedRoute extends GoRouteData with $PaymentConfirmedRoute {
  const PaymentConfirmedRoute({required this.amount});
  final String amount;
  @override
  Widget build(BuildContext context, GoRouterState state) => PaymentConfirmedScreen(amount: amount);
}

class SelectPaymentRoute extends GoRouteData with $SelectPaymentRoute {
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
      create: (context) => CheckoutBloc(
        repository: sl(),
        deliveryAddressLocalDatasource: sl(),
      ),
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

class GiftSubscriptionRoute extends GoRouteData with $GiftSubscriptionRoute {
  const GiftSubscriptionRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => const GiftSubscriptionScreen();
}

class SelectPlanRoute extends GoRouteData with $SelectPlanRoute {
  const SelectPlanRoute({
    required this.email,
    this.phoneNumber,
    this.recipientName,
    this.isGift = false,
  });
  
  final String email;
  final String? phoneNumber;
  final String? recipientName;
  final bool isGift;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => GetSubscriptionBloc(subscriptionRepository: sl()),
      child: SelectPlanScreen(
        email: email,
        isGift: isGift,
        phoneNumber: phoneNumber,
        recipientName: recipientName,
      ),
    );
  }
}


class UserCoachProfileRoute extends GoRouteData with $UserCoachProfileRoute {
  const UserCoachProfileRoute({required this.$extra});
  final Map<String, dynamic>? $extra;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    final data = $extra!;
    return CoachProfileScreen(
      fullname: data['fullName'],
      gender: data['gender'],
      image: data['image'],
      isVerified: data['isVerified'],
      location: data['location'],
      specialties: data['specialties'],
      yearsOfExperience: data['yearsOfExperience'],
    );
  }
}

class UserChatListRoute extends GoRouteData with $UserChatListRoute {
  const UserChatListRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => ChatListScreen();
}

class UserChatRoute extends GoRouteData with $UserChatRoute {
  const UserChatRoute({required this.chatId});
  final String chatId;
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      ChatScreen(chatId: chatId);
}

class UserVoiceCallRoute extends GoRouteData with $UserVoiceCallRoute {
  const UserVoiceCallRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => VoiceCallScreen();
}

class UserVideoCallRoute extends GoRouteData with $UserVideoCallRoute {
  const UserVideoCallRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => VideoCallScreen();
}

class UserCallHistoryRoute extends GoRouteData with $UserCallHistoryRoute {
  const UserCallHistoryRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => CallHistoryBloc(callRepository: sl()),
      child: CallHistoryScreen(),
    );
  }
}
