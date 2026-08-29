import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/user_app/features/diet/presentation/routes/diet_route.dart';
import 'package:muta_app/user_app/features/home/user_app_shell.dart';
import 'package:muta_app/shared_features/muta_store/presentation/routes/muta_store_routes.dart';

import 'package:muta_app/user_app/features/workout_plans/presentation/routes/workout_route.dart';

import '../../shared_features/chats/presentation/routes/user_chat_routes.dart';
import '../../shared_features/forum/presentation/routes/user_forum_route.dart';
import '../../user_app/features/home/presentation/route/home_route.dart';

import 'package:muta_app/shared/bloc_providers.dart';

import '../../user_app/features/subscription/presentation/routes/subscription_route.dart';

final GlobalKey<NavigatorState> userShellNavigatorKey =
    GlobalKey<NavigatorState>(debugLabel: 'userShell');

const userBottomNavShellRoute = TypedShellRoute<UserBottomNavShellRouteData>(
  routes: [
    homeRoute,
    dietRoute,
    workoutRoute,
    userMutaStoreRoute,
    userChatRoute,
    userForumRoute,
    giftSubscriptionRoute,
  ],
);

class UserBottomNavShellRouteData extends ShellRouteData {
  const UserBottomNavShellRouteData();
  static final GlobalKey<NavigatorState> $navigatorKey = userShellNavigatorKey;

  @override
  Widget builder(BuildContext context, GoRouterState state, Widget navigator) {
    return MultiBlocProvider(
      providers: [...sharedBlocProviders, ...userBlocProviders],
      child: UserAppShell(child: navigator),
    );
  }
}
