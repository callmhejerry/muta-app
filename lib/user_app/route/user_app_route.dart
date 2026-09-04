import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/user_app/features/subscription/presentation/routes/subscription_route.dart';
import 'package:muta_app/user_app/features/user_profile/domain/entities/user_entity.dart';

import '../../coach_app/guidance/presentation/routes/guidance_routes.dart';
import '../../shared_features/calls/presentation/routes/user_call_route.dart';
import '../../shared_features/chats/presentation/routes/user_chat_routes.dart';
import '../../shared_features/coach/presentation/routes/coach_routes.dart';
import '../../shared_features/coach/presentation/screens/coach_profile_screen.dart';
import '../../shared_features/forum/presentation/routes/user_forum_route.dart';
import '../../shared_features/notification/presentation/routes/user_notification_route.dart';
import '../features/home/presentation/route/home_route.dart';
import '../../core/router/user_shell_route.dart';
import '../../shared/bloc_providers.dart';
import '../features/diet/domain/entities/diet_plan_entity.dart';
import '../features/diet/presentation/routes/diet_route.dart';
import '../../shared_features/muta_store/presentation/routes/muta_store_routes.dart';
import '../features/user_profile/presentation/user_profile_route/user_profile_route.dart';
import '../features/workout_plans/domain/entities/workout_plan_entity.dart';
import '../features/workout_plans/presentation/routes/workout_route.dart';

part 'user_app_route.g.dart';

final GlobalKey<NavigatorState> userAppNavigatorKey =
    GlobalKey<NavigatorState>();

@TypedShellRoute<UserAppRoute>(
  routes: [
    userBottomNavShellRoute,
    userProfileRoute,
    subscriptionRoute,
    userNotificationRoute,
    viewCoachProfileRoute,
    userVideoCallRoute,
    userVoiceCallRoute,
    userCallHistory,
    userChatRoute,
  ],
)
class UserAppRoute extends ShellRouteData {
  static final GlobalKey<NavigatorState> $navigatorKey = userAppNavigatorKey;

  @override
  Widget builder(BuildContext context, GoRouterState state, Widget navigator) {
    return MultiBlocProvider(
      providers: [...sharedBlocProviders, ...userBlocProviders],
      child: navigator,
    );
  }
}
