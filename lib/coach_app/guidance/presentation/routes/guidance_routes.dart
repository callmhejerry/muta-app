import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/coach_app/guidance/presentation/screens/view_recommeded_workout_plan.dart';
import 'package:muta_app/coach_app/routes/coach_app_routes.dart';
import 'package:muta_app/locator.dart';
import 'package:muta_app/user_app/features/diet/bloc/diet_screen_bloc/diet_screen_bloc.dart';
import 'package:muta_app/user_app/features/diet/presentation/screens/view_all_diet_screen.dart';
import 'package:muta_app/user_app/features/user_profile/domain/entities/user_entity.dart';
import 'package:muta_app/user_app/features/workout_plans/presentation/screen/view_workout_plans_screen.dart';
import 'package:muta_app/user_app/route/user_app_route.dart';

import '../../../../shared_features/coach/bloc/coach_guidance_bloc/coach_guidance_bloc.dart';
import '../../../../user_app/features/workout_plans/bloc/workout_screen_bloc/workout_screen_bloc.dart';
import '../screens/personalized_guide_screen.dart';
import '../screens/view_recommended_dietplan_screen.dart';

const viewPersonalizedGuidanceRoute =
    TypedGoRoute<ViewPersonalizedGuidanceRoute>(
      path: "personalized-guidance",
      routes: [
        TypedGoRoute<ViewRecommendedWorkoutPlanRoute>(
          path: "view-recommended-workout-plan",
        ),
        TypedGoRoute<ViewRecommendedDietplanRoute>(
          path: "view-recommended-dietplan",
        ),
      ],
    );

const createPeronalizedGuidanceRoute =
    TypedGoRoute<CreatePersonalisedGuidanceRoute>(
      path: "create-guidance",
      routes: [
        TypedGoRoute<ViewWorkoutPlansRoute>(path: 'view-workout-plan'),
        TypedGoRoute<ViewAllDietRoute>(path: 'view-all-diet-plan'),
      ],
    );

class ViewPersonalizedGuidanceRoute extends GoRouteData
    with $ViewPersonalizedGuidanceRoute {
  static final $parentNavigatorKey = userAppNavigatorKey;

  final UserEntity $extra;

  ViewPersonalizedGuidanceRoute({required this.$extra});

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => CoachGuidanceBloc(coachGuidanceRepository: sl()),
      child: PersonalizedGuideScreen(user: $extra),
    );
  }
}

class CreatePersonalisedGuidanceRoute extends GoRouteData
    with $CreatePersonalisedGuidanceRoute {
  final UserEntity $extra;

  CreatePersonalisedGuidanceRoute({required this.$extra});
  static final $parentNavigatorKey = coachAppNavigatorKey;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => CoachGuidanceBloc(coachGuidanceRepository: sl()),
      child: PersonalizedGuideScreen(user: $extra),
    );
  }
}

class ViewRecommendedDietplanRoute extends GoRouteData
    with $ViewRecommendedDietplanRoute {
  final String? coachImage;
  final String coachName;
  final String coachId;
  final bool isVerified;
  final UserEntity? $extra;
  static final $parentNavigatorKey = userAppNavigatorKey;

  ViewRecommendedDietplanRoute({
    required this.coachImage,
    required this.coachName,
    required this.coachId,
    required this.isVerified,
    required this.$extra,
  });
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return ViewRecommendedDietplanScreen(
      coachImage: coachImage,
      coachName: coachName,
      coachId: coachId,
      isVerified: isVerified,
    );
  }
}

class ViewRecommendedWorkoutPlanRoute extends GoRouteData
    with $ViewRecommendedWorkoutPlanRoute {
  final String? coachImage;
  final String coachName;
  final String coachId;
  final bool isVerified;
  final UserEntity? $extra;
  static final $parentNavigatorKey = userAppNavigatorKey;
  ViewRecommendedWorkoutPlanRoute({
    required this.coachImage,
    required this.coachName,
    required this.coachId,
    required this.isVerified,
    required this.$extra,
  });
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return ViewRecommededWorkoutPlan(
      coachImage: coachImage,
      coachName: coachName,
      coachId: coachId,
      isVerified: isVerified,
    );
  }
}

class ViewWorkoutPlansRoute extends GoRouteData with $ViewWorkoutPlansRoute {
  const ViewWorkoutPlansRoute({required this.$extra});
  final UserEntity $extra;
  static final $parentNavigatorKey = coachAppNavigatorKey;
  @override
  Widget build(BuildContext context, GoRouterState state) => BlocProvider(
    create: (context) => WorkoutScreenBloc(workoutPlanRepository: sl()),
    child: const ViewWorkoutPlansScreen(),
  );
}

class ViewAllDietRoute extends GoRouteData with $ViewAllDietRoute {
  const ViewAllDietRoute({required this.$extra});
  static final $parentNavigatorKey = coachAppNavigatorKey;
  final UserEntity $extra;
  @override
  Widget build(BuildContext context, GoRouterState state) => BlocProvider(
    create: (context) => DietScreenBloc(dietRepository: sl()),
    child: const ViewAllDietScreen(),
  );
}
