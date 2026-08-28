import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../../locator.dart';
import '../../../../route/user_app_route.dart';
import '../../bloc/get_subscription_bloc/get_subscription_bloc.dart';
import '../../bloc/select_coach_bloc/select_coach_bloc.dart';
import '../../bloc/select_coach_bloc/select_coach_bloc_event.dart';
import '../../entities/subscription_plan_entity.dart';
import '../screens/coupon_codes_screen.dart';
import '../screens/gift_received_screen.dart';
import '../screens/gift_sent_screen.dart';
import '../screens/manage_subcription_new_screen.dart';
import '../screens/muta_features_screens.dart';
import '../screens/premuim_notice_screen.dart';
import '../screens/select_coach_screen.dart';
import '../screens/subscription_history_screen.dart';
import '../screens/subscription_payment_confirmed_screen.dart';

const subscriptionRoute = TypedGoRoute<SubscriptionRoute>(
  path: '/subscription',
  routes: [
    TypedGoRoute<SubscriptionPaymentConfirmedRoute>(
      path: 'subscription-payment-confirmed',
    ),
    TypedGoRoute<ManageSubscriptionRoute>(path: 'manage-subscription'),

    TypedGoRoute<MutaFeaturesRoute>(path: 'muta-features'),

    TypedGoRoute<ManageSubscriptionRoute>(path: 'manage-subscription'),
    TypedGoRoute<CouponCodesRoute>(path: 'coupon-codes'),
    TypedGoRoute<GiftSentRoute>(path: 'gift-sent'),
    TypedGoRoute<GiftReceivedRoute>(path: 'gift-received'),
    TypedGoRoute<SubscriptionHistoryRoute>(path: 'subscription-history'),
    TypedGoRoute<SelectCoachRoute>(path: 'select-coach'),
    TypedGoRoute<CouponCodesRoute>(path: 'coupon-codes'),
    TypedGoRoute<GiftSentRoute>(path: 'gift-sent'),
  ],
);

class SubscriptionRoute extends GoRouteData with $SubscriptionRoute {
  const SubscriptionRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              GetSubscriptionBloc(subscriptionRepository: sl()),
        ),
      ],
      child: PremuimNoticeScreen(),
    );
  }
}

class MutaFeaturesRoute extends GoRouteData with $MutaFeaturesRoute {
  const MutaFeaturesRoute({required this.$extra});
  final Map<String, dynamic>? $extra;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    // If $extra isn't provided we might get null, we have to handle it depending on how they passed state.extra
    final subcriptionPlan = SubscriptionPlanEntity.fromJson($extra ?? {});
    return MutaFeaturesScreens(subscriptionPlanEntity: subcriptionPlan);
  }
}

class SubscriptionPaymentConfirmedRoute extends GoRouteData
    with $SubscriptionPaymentConfirmedRoute {
  const SubscriptionPaymentConfirmedRoute({
    required this.amount,
    required this.duration,
    this.isGift,
    this.paystackReference,
    this.recipientEmail,
  });

  final String amount;
  final String duration;
  final String? isGift;
  final String? paystackReference;
  final String? recipientEmail;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return SubscriptionPaymentConfirmedScreen(
      amount: amount,
      duration: duration,
      paystackReference: paystackReference,
      isGift: isGift == null || isGift == "false" ? false : true,
      recipientEmail: recipientEmail,
    );
  }
}

class ManageSubscriptionRoute extends GoRouteData
    with $ManageSubscriptionRoute {
  const ManageSubscriptionRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return ManageSubscriptionNewScreen();
  }
}

class CouponCodesRoute extends GoRouteData with $CouponCodesRoute {
  const CouponCodesRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return CouponCodesScreen();
  }
}

class GiftSentRoute extends GoRouteData with $GiftSentRoute {
  const GiftSentRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return GiftSentScreen();
  }
}

class GiftReceivedRoute extends GoRouteData with $GiftReceivedRoute {
  const GiftReceivedRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return GiftReceivedScreen();
  }
}

class SubscriptionHistoryRoute extends GoRouteData
    with $SubscriptionHistoryRoute {
  const SubscriptionHistoryRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return SubscriptionHistoryScreen();
  }
}

class SelectCoachRoute extends GoRouteData with $SelectCoachRoute {
  const SelectCoachRoute({this.couponCode});
  final String? couponCode;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) =>
          SelectCoachBloc(subscriptionRepository: sl())
            ..add(SelectCoachLoadInitialCoaches()),
      child: SelectCoachScreen(couponCode: couponCode),
    );
  }
}
