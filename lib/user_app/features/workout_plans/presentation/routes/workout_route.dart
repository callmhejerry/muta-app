import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../../locator.dart';
import '../../../../route/user_app_route.dart';
import '../../bloc/workout_category_bloc/workout_category_bloc.dart';
import '../../bloc/workout_details_bloc/workout_details_bloc.dart';
import '../../domain/entities/workout_plan_entity.dart';
import '../screen/workout_category_screen.dart';
import '../screen/workout_details_screen.dart';
import '../screen/workout_plans_screen.dart';

const workoutRoute = TypedGoRoute<WorkoutRoute>(
  path: "/workout",
  routes: [
    TypedGoRoute<WorkoutDetailsRoute>(path: 'workout-details'),
    TypedGoRoute<WorkoutCategoryRoute>(path: 'workout-category'),
  ],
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

class WorkoutCategoryRoute extends GoRouteData with $WorkoutCategoryRoute {
  const WorkoutCategoryRoute({
    required this.categoryName,
    required this.categoryId,
  });
  final String categoryName;
  final String categoryId;
  static final $parentNavigatorKey = userAppNavigatorKey;
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => WorkoutCategoryBloc(workoutRepository: sl()),
      child: WorkoutCategoryScreen(
        categoryName: categoryName,
        categoryId: categoryId,
      ),
    );
  }
}
