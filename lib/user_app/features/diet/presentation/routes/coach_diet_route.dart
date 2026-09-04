import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/locator.dart';
import 'package:muta_app/user_app/features/diet/bloc/diet_category_bloc/diet_category_bloc.dart';
import 'package:muta_app/user_app/features/diet/bloc/diet_plan_bloc/diet_plan_bloc.dart';
import 'package:muta_app/user_app/features/diet/presentation/screens/diet_category_screen.dart';
import 'package:muta_app/user_app/features/diet/presentation/screens/diet_details_screen.dart';
import 'package:muta_app/user_app/features/diet/presentation/screens/diet_screen.dart';

import '../../../../../coach_app/routes/coach_app_routes.dart';

import '../../domain/entities/diet_plan_entity.dart';

const coachDietRoute = TypedGoRoute<CoachDietRoute>(
  path: "/coach/diet",
  routes: [
    TypedGoRoute<CoachDietCategoryScreenRoute>(path: "category/:categoryId"),
    TypedGoRoute<CoachDietDetailsRoute>(path: "diet-details"),
  ],
);

class CoachDietRoute extends GoRouteData with $CoachDietRoute {
  const CoachDietRoute();
  // static final $parentNavigatorKey = coachAppNavigatorKey;
  @override
  Widget build(BuildContext context, GoRouterState state) => const DietScreen();
}

class CoachDietCategoryScreenRoute extends GoRouteData
    with $CoachDietCategoryScreenRoute {
  final String categoryId;
  final String categoryName;

  // static final $parentNavigatorKey = coachAppNavigatorKey;

  CoachDietCategoryScreenRoute({
    required this.categoryId,
    required this.categoryName,
  });

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => DietCategoryBloc(dietRepository: sl()),
      child: DietCategoryScreen(
        categoryId: categoryId,
        categoryName: categoryName,
      ),
    );
  }
}

class CoachDietDetailsRoute extends GoRouteData with $CoachDietDetailsRoute {
  // static final $parentNavigatorKey = coachAppNavigatorKey;
  const CoachDietDetailsRoute({required this.$extra});
  final DietPlanEntity? $extra;
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) =>
          DietPlanBloc(dietPlan: $extra!, dietRepository: sl())
            ..getDietMealPlans(dietPlanId: $extra!.id),
      child: DietDetailsScreen(),
    );
  }
}
