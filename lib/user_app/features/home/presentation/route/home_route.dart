import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/user_app/features/home/presentation/screens/weekly_challenge_screen.dart';
import 'package:muta_app/user_app/features/subscription/presentation/screens/view_redeem_code_screen.dart';

import '../../../../../coach_app/guidance/presentation/routes/guidance_routes.dart';
import '../../../../../locator.dart';
import '../../../../route/user_app_route.dart';
import '../../../subscription/bloc/view_gift_code_bloc/view_gift_code_bloc.dart';
import '../screens/daily_challenge_screen.dart';
import '../screens/health_nugget_screen.dart';
import '../screens/home_screen.dart';

const homeRoute = TypedGoRoute<HomeRoute>(
  path: '/users',
  routes: [
    TypedGoRoute<UserHealthNuggetScreenRoute>(path: 'health-nugget'),
    TypedGoRoute<ViewRedeemCodeRoute>(path: 'view-redeem-code-screen'),
    TypedGoRoute<DailyChallengeRoute>(path: 'daily-challenge'),
    TypedGoRoute<WeeklyChallengeRoute>(path: 'weekly-challenge'),
    viewPersonalizedGuidanceRoute,
  ],
);

class HomeRoute extends GoRouteData with $HomeRoute {
  const HomeRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => const HomeScreen();
}

class UserHealthNuggetScreenRoute extends GoRouteData
    with $UserHealthNuggetScreenRoute {
  static final $parentNavigatorKey = userAppNavigatorKey;

  const UserHealthNuggetScreenRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const HealthNuggetScreen();
}

class ViewRedeemCodeRoute extends GoRouteData with $ViewRedeemCodeRoute {
  const ViewRedeemCodeRoute({this.paystackReferenceCode});
  final String? paystackReferenceCode;

  static final $parentNavigatorKey = userAppNavigatorKey;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => ViewGiftCodeBloc(subscriptionRepository: sl()),
      child: ViewRedeemCodeScreen(
        paystackReferenceCode: paystackReferenceCode ?? '',
      ),
    );
  }
}

class DailyChallengeRoute extends GoRouteData with $DailyChallengeRoute {
  static final $parentNavigatorKey = userAppNavigatorKey;
  const DailyChallengeRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      DailyChallengeScreen();
}

class WeeklyChallengeRoute extends GoRouteData with $WeeklyChallengeRoute {
  static final $parentNavigatorKey = userAppNavigatorKey;
  const WeeklyChallengeRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      WeeklyChallengeScreen();
}
