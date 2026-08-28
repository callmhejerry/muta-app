import 'package:muta_app/features/chats/presentation/screens/chat_list_screen.dart';
import 'package:muta_app/features/chats/presentation/screens/chat_screen.dart';
import 'package:muta_app/features/calls/presentation/screens/voice_call_screen.dart';
import 'package:muta_app/features/calls/presentation/screens/video_call_screen.dart';
import 'package:muta_app/features/calls/presentation/screens/call_history_screen.dart';
import 'package:muta_app/features/calls/bloc/call_history_bloc/call_history_bloc.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/user_app/features/muta_store/bloc/checkout_bloc/checkout_bloc.dart';
import 'package:muta_app/user_app/features/muta_store/bloc/current_order_price_bloc/current_order_price_bloc.dart';
import 'package:muta_app/user_app/features/muta_store/presentation/screen/cart_screen.dart';
import 'package:muta_app/user_app/features/muta_store/presentation/screen/muta_store_screen.dart';
import 'package:muta_app/user_app/features/muta_store/presentation/screen/search_product_screen.dart';

import '../user_app/features/home/coach_app_shell.dart';
import 'package:flutter/material.dart';
import 'package:muta_app/shared/bloc_providers.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/features/coach/bloc/coach_verification_bloc/coach_verification_bloc.dart';
import 'package:muta_app/features/forum/presentation/screens/forum_screen.dart';
import 'package:muta_app/user_app/features/home/presentation/screens/coach_overview_screen.dart';
import 'package:muta_app/features/shared/service/image_service.dart';
import 'package:muta_app/user_app/features/user_profile/bloc/change_password_bloc/change_password_bloc.dart';
import 'package:muta_app/user_app/features/user_profile/bloc/personal_overview_bloc/personal_overview_bloc.dart';
import 'package:muta_app/user_app/features/user_profile/bloc/verify_phone_number_bloc/verify_phone_number_bloc.dart';
import 'package:muta_app/user_app/features/user_profile/presentation/screens/account_setting_screen.dart';
import 'package:muta_app/user_app/features/user_profile/presentation/screens/change_password_screen.dart';
import 'package:muta_app/features/coach/presentation/screens/coach_personal_overview_screen.dart';
import 'package:muta_app/features/coach/presentation/screens/coach_profile_screen.dart';
import 'package:muta_app/user_app/features/user_profile/presentation/screens/coach_profile_screen.dart';
import 'package:muta_app/features/coach/presentation/screens/coach_verification_screen.dart';
import 'package:muta_app/user_app/features/user_profile/presentation/screens/notification_setting_screeen.dart';
import 'package:muta_app/user_app/features/user_profile/presentation/screens/phone_number_verification_screen.dart';
import 'package:muta_app/user_app/features/user_profile/presentation/screens/security_screen.dart';
import 'package:muta_app/user_app/features/user_profile/presentation/screens/support_screen.dart';
import 'package:muta_app/user_app/features/user_profile/domain/repositories/user_repository.dart';
import 'package:muta_app/locator.dart';

import '../user_app/features/muta_store/bloc/product_category_bloc/product_category_bloc.dart';
import '../user_app/features/muta_store/bloc/search_product_bloc/search_product_bloc.dart';
import '../user_app/features/muta_store/presentation/screen/favorite_screen.dart';
import '../user_app/features/muta_store/presentation/screen/order_history_screen.dart';
import '../user_app/features/muta_store/presentation/screen/payment_confirmed_screen.dart';
import '../user_app/features/muta_store/presentation/screen/product_categories_screen.dart';
import '../user_app/features/muta_store/presentation/screen/select_payment_screen.dart';

part 'coach_shell_route.g.dart';

final GlobalKey<NavigatorState> coachShellNavigatorKey =
    GlobalKey<NavigatorState>(debugLabel: 'coachShell');

@TypedShellRoute<CoachShellRouteData>(
  routes: [
    TypedGoRoute<CoachOverviewRoute>(path: '/coach-overview'),

    TypedGoRoute<CoachCoachProfileRoute>(path: '/coach-profile'),
    TypedGoRoute<CoachChatRoute>(path: '/chat'),
    TypedGoRoute<CoachVoiceCallRoute>(path: '/voice-call'),
    TypedGoRoute<CoachVideoCallRoute>(path: '/video-call'),

    TypedGoRoute<CoachChatListRoute>(path: '/coach-chat-list'),
    TypedGoRoute<CoachCallHistoryRoute>(path: '/coach-call-history'),
    TypedGoRoute<CoachForumRoute>(path: '/coach-forum'),
    TypedGoRoute<CoachMutaStoreRoute>(
      path: '/coach-muta-store',
      routes: [
        TypedGoRoute<CoachSearchProductRoute>(path: 'search-product'),
        TypedGoRoute<CoachProductCategoriesRoute>(path: 'product-categories'),
        TypedGoRoute<CoachFavoriteProductRoute>(path: 'favorite-product'),
        TypedGoRoute<CoachCartRoute>(path: 'cart'),
        TypedGoRoute<CoachOrderHistoryRoute>(path: 'order-history'),
        TypedGoRoute<CoachPaymentConfirmedRoute>(path: 'payment-confirmed'),
        TypedGoRoute<CoachSelectPaymentRoute>(path: 'select-payment'),
      ],
    ),
    TypedGoRoute<CoachUserProfileRoute>(
      path: '/coach-user-profile',
      routes: [
        TypedGoRoute<CoachPersonalOverviewRoute>(
          path: 'coach-personal-overview',
        ),
        TypedGoRoute<CoachAccountSettingRoute>(
          path: 'account-setting',
          routes: [
            TypedGoRoute<CoachPhoneNumberVerificationRoute>(
              path: 'phone-number-verification',
            ),
          ],
        ),
        TypedGoRoute<CoachSupportRoute>(path: 'support'),
        TypedGoRoute<CoachNotificationSettingRoute>(
          path: 'notification-setting',
        ),
        TypedGoRoute<CoachSecurityRoute>(
          path: 'security',
          routes: [
            TypedGoRoute<CoachChangePasswordRoute>(path: 'change-password'),
          ],
        ),
        TypedGoRoute<CoachVerificationRoute>(path: 'coach-verification-screen'),
      ],
    ),
  ],
)
class CoachShellRouteData extends ShellRouteData {
  const CoachShellRouteData();
  static final GlobalKey<NavigatorState> $navigatorKey = coachShellNavigatorKey;
  @override
  Widget builder(BuildContext context, GoRouterState state, Widget navigator) {
    return MultiBlocProvider(
      providers: [...sharedBlocProviders, ...coachBlocProviders],
      child: CoachAppShell(child: navigator),
    );
  }
}

class CoachOverviewRoute extends GoRouteData with $CoachOverviewRoute {
  const CoachOverviewRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      CoachOverviewScreen();
}

class CoachCallHistoryRoute extends GoRouteData with $CoachCallHistoryRoute {
  const CoachCallHistoryRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => CallHistoryBloc(callRepository: sl()),
      child: CallHistoryScreen(),
    );
  }
}

class CoachForumRoute extends GoRouteData with $CoachForumRoute {
  const CoachForumRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => ForumScreen();
}

class CoachMutaStoreRoute extends GoRouteData with $CoachMutaStoreRoute {
  const CoachMutaStoreRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => MutaStoreScreen();
}

class CoachSearchProductRoute extends GoRouteData
    with $CoachSearchProductRoute {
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
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      FavoriteProductScreen();
}

class CoachCartRoute extends GoRouteData with $CoachCartRoute {
  const CoachCartRoute();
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
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      OrderHistoryScreen();
}

class CoachPaymentConfirmedRoute extends GoRouteData
    with $CoachPaymentConfirmedRoute {
  const CoachPaymentConfirmedRoute({required this.amount});
  final String amount;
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

class CoachUserProfileRoute extends GoRouteData with $CoachUserProfileRoute {
  const CoachUserProfileRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const CoachUserProfileScreen();
}

class CoachPersonalOverviewRoute extends GoRouteData
    with $CoachPersonalOverviewRoute {
  const CoachPersonalOverviewRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => PersonalOverviewBloc(
        userRepository: sl(),
        imageService: sl<ImageService>(),
      ),
      child: const CoachPersonalOverviewScreen(),
    );
  }
}

class CoachAccountSettingRoute extends GoRouteData
    with $CoachAccountSettingRoute {
  const CoachAccountSettingRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const AccountSettingScreen();
}

class CoachPhoneNumberVerificationRoute extends GoRouteData
    with $CoachPhoneNumberVerificationRoute {
  const CoachPhoneNumberVerificationRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) =>
          VerifyPhoneNumberBloc(userRepository: sl<IUserRepository>()),
      child: PhoneNumberVerificationScreen(),
    );
  }
}

class CoachSupportRoute extends GoRouteData with $CoachSupportRoute {
  const CoachSupportRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const SupportScreen();
}

class CoachNotificationSettingRoute extends GoRouteData
    with $CoachNotificationSettingRoute {
  const CoachNotificationSettingRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const NotificationSettingScreeen();
}

class CoachSecurityRoute extends GoRouteData with $CoachSecurityRoute {
  const CoachSecurityRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => SecurityScreen();
}

class CoachChangePasswordRoute extends GoRouteData
    with $CoachChangePasswordRoute {
  const CoachChangePasswordRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => ChangePasswordBloc(userRepository: sl()),
      child: const ChangePasswordScreen(),
    );
  }
}

class CoachVerificationRoute extends GoRouteData with $CoachVerificationRoute {
  const CoachVerificationRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => CoachVerificationBloc(
        coachVerificationRepo: sl(),
        filePickerService: sl(),
        fileUploadDatasource: sl(),
      ),
      child: const CoachVerificationScreen(),
    );
  }
}

class CoachCoachProfileRoute extends GoRouteData with $CoachCoachProfileRoute {
  const CoachCoachProfileRoute({required this.$extra});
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

class CoachChatRoute extends GoRouteData with $CoachChatRoute {
  const CoachChatRoute({required this.chatId});
  final String chatId;
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      ChatScreen(chatId: chatId);
}

class CoachVoiceCallRoute extends GoRouteData with $CoachVoiceCallRoute {
  const CoachVoiceCallRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => VoiceCallScreen();
}

class CoachVideoCallRoute extends GoRouteData with $CoachVideoCallRoute {
  const CoachVideoCallRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => VideoCallScreen();
}

class CoachChatListRoute extends GoRouteData with $CoachChatListRoute {
  const CoachChatListRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => ChatListScreen();
}
