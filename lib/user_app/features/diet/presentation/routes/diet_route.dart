import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/locator.dart';
import 'package:muta_app/user_app/features/diet/bloc/diet_category_bloc/diet_category_bloc.dart';
import 'package:muta_app/user_app/features/diet/bloc/diet_plan_bloc/diet_plan_bloc.dart';
import 'package:muta_app/user_app/features/diet/presentation/screens/diet_category_screen.dart';
import 'package:muta_app/user_app/features/diet/presentation/screens/diet_details_screen.dart';
import 'package:muta_app/user_app/features/diet/presentation/screens/diet_screen.dart';

import '../../../../route/user_app_route.dart';
import '../../domain/entities/diet_plan_entity.dart';

const dietRoute = TypedGoRoute<DietRoute>(
  path: "/diet",
  routes: [
    TypedGoRoute<DietCategoryScreenRoute>(path: "category/:categoryId"),
    TypedGoRoute<DietDetailsRoute>(path: "diet-details"),
    TypedGoRoute<DietCategoryRoute>(path: 'diet-category'),
  ],
);

class DietRoute extends GoRouteData with $DietRoute {
  const DietRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => const DietScreen();
}

class DietCategoryScreenRoute extends GoRouteData
    with $DietCategoryScreenRoute {
  final String categoryId;
  final String categoryName;

  static final $parentNavigatorKey = userAppNavigatorKey;

  DietCategoryScreenRoute({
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

class DietDetailsRoute extends GoRouteData with $DietDetailsRoute {
  static final $parentNavigatorKey = userAppNavigatorKey;

  const DietDetailsRoute({required this.$extra});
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

class DietCategoryRoute extends GoRouteData with $DietCategoryRoute {
  const DietCategoryRoute({
    required this.categoryName,
    required this.categoryId,
  });
  final String categoryName;
  final String categoryId;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => DietCategoryBloc(dietRepository: sl()),
      child: DietCategoryScreen(
        categoryName: categoryName,
        categoryId: categoryId,
      ),
    );
  }
}
