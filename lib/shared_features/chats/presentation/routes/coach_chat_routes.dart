import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/user_app/features/analysis/bloc/weight_trend_bloc/weight_trend_bloc.dart';
import 'package:muta_app/user_app/features/analysis/presentation/screens/analysis_screen.dart';
import 'package:muta_app/user_app/features/user_profile/domain/entities/user_entity.dart';

import '../../../../coach_app/routes/coach_app_routes.dart';
import '../../../../locator.dart';
import '../../../../user_app/features/analysis/bloc/analysis_screen_bloc/analysis_screen_bloc.dart';
import '../screens/chat_list_screen.dart';
import '../screens/chat_screen.dart';
import '../screens/view_user_profile_screen.dart';

const coachChatRoute = TypedGoRoute<CoachChatListRoute>(
  path: '/coach/chat',
  routes: [
    TypedGoRoute<CoachChatRoute>(
      path: ':chatId',
      routes: [
        TypedGoRoute<ViewUserScreenRoute>(
          path: 'view-user',
          routes: [
            TypedGoRoute<ViewUserFitnessAnalysisRoute>(path: "analytics"),
          ],
        ),
      ],
    ),
  ],
);

class CoachChatRoute extends GoRouteData with $CoachChatRoute {
  static final $parentNavigatorKey = coachAppNavigatorKey;

  const CoachChatRoute({required this.chatId});
  final String chatId;
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      ChatScreen(chatId: chatId);
}

class CoachChatListRoute extends GoRouteData with $CoachChatListRoute {
  const CoachChatListRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      ChatListScreen(showBackArrow: false);
}

class ViewUserScreenRoute extends GoRouteData with $ViewUserScreenRoute {
  static final $parentNavigatorKey = coachAppNavigatorKey;

  const ViewUserScreenRoute({required this.$extra, required this.chatId});
  final UserEntity $extra;
  final String chatId;
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      ViewUserProfileScreen(user: $extra, chatId: chatId);
}

class ViewUserFitnessAnalysisRoute extends GoRouteData
    with $ViewUserFitnessAnalysisRoute {
  const ViewUserFitnessAnalysisRoute({
    required this.$extra,
    required this.chatId,
  });

  final UserEntity $extra;
  final String chatId;
  static final $parentNavigatorKey = coachAppNavigatorKey;
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => AnalysisScreenBloc(analysisrepository: sl()),
        ),
        BlocProvider(
          create: (context) => WeightTrendBloc(analysisRepository: sl()),
        ),
      ],
      child: AnalysisScreen(
        userId: $extra.id,
        userName: $extra.firstName ?? "",
      ),
    );
  }
}
