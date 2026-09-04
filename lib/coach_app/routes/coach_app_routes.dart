import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/coach_app/guidance/presentation/routes/guidance_routes.dart';
import 'package:muta_app/shared/bloc_providers.dart';
import 'package:muta_app/shared_features/calls/presentation/routes/coach_call_route.dart';
import 'package:muta_app/user_app/features/workout_plans/presentation/routes/coach_workout_route.dart';

import '../../core/router/coach_shell_route.dart';
import '../../shared_features/chats/presentation/routes/coach_chat_routes.dart';
import '../../shared_features/forum/presentation/routes/coach_forum_route.dart';
import '../../shared_features/muta_store/presentation/routes/coach_muta_store_route.dart';
import '../../shared_features/notification/presentation/routes/coach_notification_route.dart';
import '../../user_app/features/diet/domain/entities/diet_plan_entity.dart';
import '../../user_app/features/diet/presentation/routes/coach_diet_route.dart';
import '../../user_app/features/user_profile/domain/entities/user_entity.dart';
import '../../user_app/features/workout_plans/domain/entities/workout_plan_entity.dart';
import '../home/presentation/routes/coach_home_routes.dart';
import '../profile/presentation/routes/coach_profile_routes.dart';
part 'coach_app_routes.g.dart';

final GlobalKey<NavigatorState> coachAppNavigatorKey =
    GlobalKey<NavigatorState>();

@TypedShellRoute<CoachAppRoute>(
  routes: [
    coachBottomNavShellRoute,
    coachNotificationRoute,
    coachVideoCallRoute,
    coachVoiceCallRoute,
    coachWorkoutRoute,
    coachDietRoute,
  ],
)
class CoachAppRoute extends ShellRouteData {
  static final GlobalKey<NavigatorState> $navigatorKey = coachAppNavigatorKey;

  @override
  Widget builder(BuildContext context, GoRouterState state, Widget navigator) {
    return MultiBlocProvider(
      providers: [...sharedBlocProviders, ...coachBlocProviders],
      child: navigator,
    );
  }
}
