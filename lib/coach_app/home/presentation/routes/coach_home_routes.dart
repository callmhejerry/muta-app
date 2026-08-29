import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/user_app/features/home/presentation/screens/health_nugget_screen.dart';

import '../../../../shared_features/calls/bloc/call_history_bloc/call_history_bloc.dart';
import '../../../../shared_features/calls/presentation/screens/call_history_screen.dart';
import '../../../../locator.dart';
import '../../../guidance/presentation/routes/guidance_routes.dart';
import '../../../routes/coach_app_routes.dart';
import '../screens/coach_overview_screen.dart';

const coachOverviewRoute = TypedGoRoute<CoachOverviewRoute>(
  path: '/coach-overview',
  routes: [
    TypedGoRoute<CoachHealthNuggetScreenRoute>(path: 'health-nugget'),
    createPeronalizedGuidanceRoute,
  ],
);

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

class CoachHealthNuggetScreenRoute extends GoRouteData
    with $CoachHealthNuggetScreenRoute {
  static final $parentNavigatorKey = coachAppNavigatorKey;

  const CoachHealthNuggetScreenRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const HealthNuggetScreen();
}
