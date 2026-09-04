import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/coach_app/routes/coach_app_routes.dart';

import '../../../../../locator.dart';
import '../../bloc/workout_category_bloc/workout_category_bloc.dart';
import '../../bloc/workout_details_bloc/workout_details_bloc.dart';
import '../../domain/entities/workout_plan_entity.dart';
import '../screen/workout_category_screen.dart';
import '../screen/workout_details_screen.dart';
import '../screen/workout_plans_screen.dart';

const coachWorkoutRoute = TypedGoRoute<CoachWorkoutRoute>(
  path: "/coach/workout",
  routes: [
    TypedGoRoute<CoachWorkoutDetailsRoute>(path: 'workout-details'),
    TypedGoRoute<CoachWorkoutCategoryRoute>(path: 'workout-category'),
  ],
);

class CoachWorkoutRoute extends GoRouteData with $CoachWorkoutRoute {
  // static final $parentNavigatorKey = coachAppNavigatorKey;
  const CoachWorkoutRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const WorkoutPlansScreen();
}

class CoachWorkoutDetailsRoute extends GoRouteData
    with $CoachWorkoutDetailsRoute {
  // static final $parentNavigatorKey = coachAppNavigatorKey;

  const CoachWorkoutDetailsRoute({required this.$extra});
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

class CoachWorkoutCategoryRoute extends GoRouteData
    with $CoachWorkoutCategoryRoute {
  const CoachWorkoutCategoryRoute({
    required this.categoryName,
    required this.categoryId,
  });
  final String categoryName;
  final String categoryId;
  // static final $parentNavigatorKey = coachAppNavigatorKey;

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
