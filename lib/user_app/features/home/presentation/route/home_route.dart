import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../../../../route/user_app_route.dart';
import '../screens/health_nugget_screen.dart';
import '../screens/home_screen.dart';

const homeRoute = TypedGoRoute<HomeRoute>(
  path: '/users/home',
  routes: [TypedGoRoute<HealthNuggetScreenRoute>(path: 'health-nugget')],
);

class HomeRoute extends GoRouteData with $HomeRoute {
  const HomeRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => const HomeScreen();
}

class HealthNuggetScreenRoute extends GoRouteData
    with $HealthNuggetScreenRoute {
  static final $parentNavigatorKey = userAppNavigatorKey;

  const HealthNuggetScreenRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const HealthNuggetScreen();
}
