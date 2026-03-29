import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/features/muta_store/bloc/checkout_bloc/checkout_bloc.dart';
import 'package:muta_app/features/muta_store/bloc/current_order_price_bloc/current_order_price_bloc.dart';
import 'package:muta_app/features/muta_store/presentation/screen/cart_screen.dart';
import 'package:muta_app/features/muta_store/presentation/screen/muta_store_screen.dart';
import 'package:muta_app/features/muta_store/presentation/screen/search_product_screen.dart';
import 'package:muta_app/router/router.dart';

import '../features/home/coach_app_shell.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/features/authentication/presentation/screens/welcome_screen.dart';
import 'package:muta_app/features/calls/bloc/call_history_bloc/call_history_bloc.dart';
import 'package:muta_app/features/calls/presentation/screens/call_history_screen.dart';
import 'package:muta_app/features/chats/presentation/screens/chat_list_screen.dart';
import 'package:muta_app/features/coach/bloc/coach_verification_bloc/coach_verification_bloc.dart';
import 'package:muta_app/features/forum/presentation/screens/forum_screen.dart';
import 'package:muta_app/features/home/presentation/screens/coach_overview_screen.dart';
import 'package:muta_app/features/shared/service/image_service.dart';
import 'package:muta_app/features/user_profile/bloc/change_password_bloc/change_password_bloc.dart';
import 'package:muta_app/features/user_profile/bloc/personal_overview_bloc/personal_overview_bloc.dart';
import 'package:muta_app/features/user_profile/bloc/verify_phone_number_bloc/verify_phone_number_bloc.dart';
import 'package:muta_app/features/user_profile/presentation/screens/account_setting_screen.dart';
import 'package:muta_app/features/user_profile/presentation/screens/change_password_screen.dart';
import 'package:muta_app/features/coach/presentation/screens/coach_personal_overview_screen.dart';
import 'package:muta_app/features/user_profile/presentation/screens/coach_profile_screen.dart';
import 'package:muta_app/features/coach/presentation/screens/coach_verification_screen.dart';
import 'package:muta_app/features/user_profile/presentation/screens/notification_setting_screeen.dart';
import 'package:muta_app/features/user_profile/presentation/screens/phone_number_verification_screen.dart';
import 'package:muta_app/features/user_profile/presentation/screens/security_screen.dart';
import 'package:muta_app/features/user_profile/presentation/screens/support_screen.dart';
import 'package:muta_app/features/onboarding/presentation/screens/getting_started_screen.dart';
import 'package:muta_app/features/user_profile/model/repository/user_repository.dart';
import 'package:muta_app/locator.dart';

import '../features/muta_store/bloc/product_category_bloc/product_category_bloc.dart';
import '../features/muta_store/bloc/search_product_bloc/search_product_bloc.dart';
import '../features/muta_store/presentation/screen/favorite_screen.dart';
import '../features/muta_store/presentation/screen/order_history_screen.dart';
import '../features/muta_store/presentation/screen/payment_confirmed_screen.dart';
import '../features/muta_store/presentation/screen/product_categories_screen.dart';
import '../features/muta_store/presentation/screen/select_payment_screen.dart';

abstract class CoachShellRoute {
  static final shellNavigatorKey = GlobalKey<NavigatorState>();
  static final route = ShellRoute(
    parentNavigatorKey: AppRouter.rootNavigatorKey,
    navigatorKey: shellNavigatorKey,
    builder: (context, state, child) {
      return CoachAppShell(child: child);
    },
    routes: [
      GoRoute(
        path: CoachOverviewScreen.path,
        name: CoachOverviewScreen.name,
        redirect: (context, state) {
          try {
            final userRepository = sl.get<UserRepository>();
            final user = userRepository.user;
            if (user == null) {
              return WelcomeScreen.path;
            }
            if (!user.isRegistrationComplete) {
              return GettingStartedScreen.path;
            }

            return null;
          } catch (e, s) {
            if (context.mounted) {
              showErrorMessage(
                e.toString(),
                context: context,
                error: e,
                stackTrace: s,
              );
            }

            return WelcomeScreen.path;
          }
        },
        builder: (context, state) {
          return CoachOverviewScreen();
        },
      ),
      GoRoute(
        path: ChatListScreen.coachPath,
        name: ChatListScreen.coachName,
        builder: (context, state) {
          return ChatListScreen(showBackArrow: false);
        },
        routes: [],
      ),
      GoRoute(
        path: CallHistoryScreen.coachPath,
        name: CallHistoryScreen.coachName,
        builder: (context, state) {
          return BlocProvider(
            create: (context) => CallHistoryBloc(callRepository: sl()),
            child: CallHistoryScreen(),
          );
        },
      ),
      GoRoute(
        path: ForumScreen.coachPath,
        name: ForumScreen.coachName,
        builder: (context, state) {
          return ForumScreen();
        },
      ),
      GoRoute(
        path: MutaStoreScreen.coachPath,
        name: MutaStoreScreen.coachName,
        builder: (context, state) {
          return MutaStoreScreen();
        },
        routes: [
          GoRoute(
            parentNavigatorKey: AppRouter.rootNavigatorKey,
            path: SearchProductScreen.coachPath,
            name: SearchProductScreen.coachName,
            builder: (context, state) {
              return BlocProvider(
                create: (context) => SearchProductBloc(productRepository: sl()),
                child: SearchProductScreen(),
              );
            },
          ),
          GoRoute(
            parentNavigatorKey: AppRouter.rootNavigatorKey,
            path: ProductCategoriesScreen.coachPath,
            name: ProductCategoriesScreen.coachName,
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
            path: FavoriteProductScreen.coachPath,
            name: FavoriteProductScreen.coachName,
            builder: (context, state) {
              return FavoriteProductScreen();
            },
          ),
          GoRoute(
            parentNavigatorKey: AppRouter.rootNavigatorKey,
            path: CartScreen.coachPath,
            name: CartScreen.coachName,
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
            path: OrderHistoryScreen.coachPath,
            name: OrderHistoryScreen.coachName,
            builder: (context, state) {
              return OrderHistoryScreen();
            },
          ),
          GoRoute(
            parentNavigatorKey: AppRouter.rootNavigatorKey,
            path: PaymentConfirmedScreen.coachPath,
            name: PaymentConfirmedScreen.coachName,
            builder: (context, state) {
              final String amount = state.uri.queryParameters['amount']!;
              return PaymentConfirmedScreen(amount: amount);
            },
          ),
          GoRoute(
            parentNavigatorKey: AppRouter.rootNavigatorKey,
            path: SelectPaymentScreen.coachPath,
            name: SelectPaymentScreen.coachName,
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
              final String? orderId = state.uri.queryParameters['orderId'];

              return BlocProvider(
                create: (context) => CheckoutBloc(
                  repository: sl(),
                  deliveryAddressLocalDatasource: sl(),
                ),
                lazy: false,
                child: SelectPaymentScreen(
                  orderId: orderId,
                  amount: amount,
                  deliveryFee: deliveryFee,
                  totalItems: totalItems,
                ),
              );
            },
          ),
        ],
      ),

      GoRoute(
        path: CoachUserProfileScreen.path,
        name: CoachUserProfileScreen.name,
        builder: (context, state) {
          return CoachUserProfileScreen();
        },
        routes: [
          GoRoute(
            parentNavigatorKey: AppRouter.rootNavigatorKey,
            path: CoachPersonalOverviewScreen.path,
            name: CoachPersonalOverviewScreen.name,
            builder: (context, state) => BlocProvider(
              create: (context) => PersonalOverviewBloc(
                userRepository: sl(),
                imageService: sl<ImageService>(),
              ),
              child: const CoachPersonalOverviewScreen(),
            ),
          ),
          GoRoute(
            parentNavigatorKey: AppRouter.rootNavigatorKey,
            path: AccountSettingScreen.coachPath,
            name: AccountSettingScreen.coachName,
            builder: (context, state) => const AccountSettingScreen(),
            routes: [
              GoRoute(
                parentNavigatorKey: AppRouter.rootNavigatorKey,
                path: PhoneNumberVerificationScreen.coachPath,
                name: PhoneNumberVerificationScreen.coachName,
                builder: (context, state) {
                  return BlocProvider(
                    create: (context) => VerifyPhoneNumberBloc(
                      userRepository: sl<UserRepository>(),
                    ),
                    child: PhoneNumberVerificationScreen(),
                  );
                },
              ),
            ],
          ),
          GoRoute(
            parentNavigatorKey: AppRouter.rootNavigatorKey,
            path: SupportScreen.coachPath,
            name: SupportScreen.coachName,
            builder: (context, state) => const SupportScreen(),
          ),
          GoRoute(
            parentNavigatorKey: AppRouter.rootNavigatorKey,
            path: NotificationSettingScreeen.coachPath,
            name: NotificationSettingScreeen.coachName,
            builder: (context, state) => const NotificationSettingScreeen(),
          ),
          GoRoute(
            parentNavigatorKey: AppRouter.rootNavigatorKey,
            path: SecurityScreen.coachPath,
            name: SecurityScreen.coachName,
            routes: [
              GoRoute(
                parentNavigatorKey: AppRouter.rootNavigatorKey,
                path: ChangePasswordScreen.coachPath,
                name: ChangePasswordScreen.coachName,
                builder: (context, state) => BlocProvider(
                  create: (context) => ChangePasswordBloc(userRepository: sl()),
                  child: const ChangePasswordScreen(),
                ),
              ),
            ],
            builder: (context, state) {
              return SecurityScreen();
            },
          ),

          GoRoute(
            parentNavigatorKey: AppRouter.rootNavigatorKey,
            path: CoachVerificationScreen.path,
            name: CoachVerificationScreen.name,
            builder: (context, state) => BlocProvider(
              create: (context) => CoachVerificationBloc(
                coachVerificationRepo: sl(),
                filePickerService: sl(),
                fileUploadDatasource: sl(),
              ),
              child: const CoachVerificationScreen(),
            ),
          ),
        ],
      ),
    ],
  );
}
