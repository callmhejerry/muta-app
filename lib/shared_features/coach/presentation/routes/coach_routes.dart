import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/shared_features/coach/presentation/screens/coach_profile_screen.dart';

import '../../../../user_app/route/user_app_route.dart';

const viewCoachProfileRoute = TypedGoRoute<ViewCoachCoachProfileRoute>(
  path: "/coach-profile",
);

class ViewCoachCoachProfileRoute extends GoRouteData
    with $ViewCoachCoachProfileRoute {
  const ViewCoachCoachProfileRoute({required this.$extra});
  final CoachProfileScreenData $extra;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return CoachProfileScreen(coachProfileScreenData: $extra);
  }
}
