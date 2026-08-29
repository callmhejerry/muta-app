import 'package:muta_app/coach_app/profile/presentation/routes/coach_profile_routes.dart';

import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/shared_features/forum/presentation/routes/coach_forum_route.dart';

import '../../coach_app/home/coach_app_shell.dart';
import 'package:flutter/material.dart';
import 'package:muta_app/shared/bloc_providers.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../coach_app/home/presentation/routes/coach_home_routes.dart';
import '../../shared_features/chats/presentation/routes/coach_chat_routes.dart';
import '../../shared_features/muta_store/presentation/routes/coach_muta_store_route.dart'
    show coachMutaStoreRoute;

final GlobalKey<NavigatorState> coachShellNavigatorKey =
    GlobalKey<NavigatorState>(debugLabel: 'coachShell');

const coachBottomNavShellRoute = TypedShellRoute<CoachShellRouteData>(
  routes: [
    coachOverviewRoute,
    coachMutaStoreRoute,
    coachChatRoute,
    coachProfileRoutes,
    coachForumRoute,
    TypedGoRoute<CoachCallHistoryRoute>(path: '/coach-call-history'),
  ],
);

class CoachShellRouteData extends ShellRouteData {
  const CoachShellRouteData();
  static final GlobalKey<NavigatorState> $navigatorKey = coachShellNavigatorKey;
  @override
  Widget builder(BuildContext context, GoRouterState state, Widget navigator) {
    return MultiBlocProvider(
      providers: [...sharedBlocProviders, ...coachBlocProviders],
      child: CoachAppShell(child: navigator),
    );
  }
}
