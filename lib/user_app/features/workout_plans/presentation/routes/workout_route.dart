import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../../locator.dart';
import '../../../../route/user_app_route.dart';
import '../../bloc/workout_details_bloc/workout_details_bloc.dart';
import '../../domain/entities/workout_plan_entity.dart';
import '../screen/workout_details_screen.dart';
import '../screen/workout_plans_screen.dart';

const workoutRoute = TypedGoRoute<WorkoutRoute>(
  path: "/workout",
  routes: [workoutDetailsRoute],
);

const workoutDetailsRoute = TypedGoRoute<WorkoutDetailsRoute>(
  path: 'workout-details',
);

class WorkoutRoute extends GoRouteData with $WorkoutRoute {
  const WorkoutRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const WorkoutPlansScreen();
}

class WorkoutDetailsRoute extends GoRouteData with $WorkoutDetailsRoute {
  static final $parentNavigatorKey = userAppNavigatorKey;

  const WorkoutDetailsRoute({required this.$extra});
  final WorkoutPlanEntity? $extra;
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) =>
          WorkoutDetailsBloc(workoutPlan: $extra!, workoutPlanRepository: sl()),
      child: WorkoutDetailsScreen(),
    );
  }
}
