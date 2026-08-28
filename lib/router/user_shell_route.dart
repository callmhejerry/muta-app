import 'package:muta_app/features/chats/presentation/screens/chat_list_screen.dart';
import 'package:muta_app/features/chats/presentation/screens/chat_screen.dart';
import 'package:muta_app/features/calls/presentation/screens/voice_call_screen.dart';
import 'package:muta_app/features/calls/presentation/screens/video_call_screen.dart';
import 'package:muta_app/features/calls/presentation/screens/call_history_screen.dart';
import 'package:muta_app/features/calls/bloc/call_history_bloc/call_history_bloc.dart';
import 'package:muta_app/features/coach/presentation/screens/coach_profile_screen.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/user_app/features/diet/presentation/routes/diet_route.dart';
import 'package:muta_app/features/forum/presentation/screens/forum_screen.dart';
import 'package:muta_app/user_app/features/home/user_app_shell.dart';
import 'package:muta_app/user_app/features/muta_store/presentation/routes/muta_store_routes.dart';
import 'package:muta_app/user_app/features/subscription/presentation/screens/select_plan_screen.dart';

import 'package:muta_app/user_app/features/workout_plans/presentation/routes/workout_route.dart';
import 'package:muta_app/locator.dart';

import '../user_app/features/home/presentation/route/home_route.dart';

import 'package:muta_app/shared/bloc_providers.dart';

import '../user_app/features/subscription/bloc/get_subscription_bloc/get_subscription_bloc.dart';
import '../user_app/features/subscription/presentation/screens/gift_subscription_screen.dart';
import '../user_app/route/user_app_route.dart';

final GlobalKey<NavigatorState> userShellNavigatorKey =
    GlobalKey<NavigatorState>(debugLabel: 'userShell');

const userBottomNavShellRoute = TypedShellRoute<UserBottomNavShellRouteData>(
  routes: [
    homeRoute,
    dietRoute,
    workoutRoute,
    mutaStoreRoute,
    TypedGoRoute<UserCoachProfileRoute>(path: '/coach-profile'),
    TypedGoRoute<UserChatListRoute>(path: '/chat-list'),
    TypedGoRoute<UserChatRoute>(path: '/chat'),
    TypedGoRoute<UserVoiceCallRoute>(path: '/voice-call'),
    TypedGoRoute<UserVideoCallRoute>(path: '/video-call'),
    TypedGoRoute<UserCallHistoryRoute>(path: '/call-history'),

    TypedGoRoute<ForumRoute>(path: '/forum'),
    TypedGoRoute<GiftSubscriptionRoute>(
      path: '/gift-subcription',
      routes: [TypedGoRoute<SelectPlanRoute>(path: 'select-plan')],
    ),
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

class ForumRoute extends GoRouteData with $ForumRoute {
  const ForumRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const ForumScreen();
}

class GiftSubscriptionRoute extends GoRouteData with $GiftSubscriptionRoute {
  const GiftSubscriptionRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const GiftSubscriptionScreen();
}

class SelectPlanRoute extends GoRouteData with $SelectPlanRoute {
  const SelectPlanRoute({
    required this.email,
    this.phoneNumber,
    this.recipientName,
    this.isGift = false,
  });

  final String email;
  final String? phoneNumber;
  final String? recipientName;
  final bool isGift;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => GetSubscriptionBloc(subscriptionRepository: sl()),
      child: SelectPlanScreen(
        email: email,
        isGift: isGift,
        phoneNumber: phoneNumber,
        recipientName: recipientName,
      ),
    );
  }
}

class UserCoachProfileRoute extends GoRouteData with $UserCoachProfileRoute {
  const UserCoachProfileRoute({required this.$extra});
  final Map<String, dynamic>? $extra;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    final data = $extra!;
    return CoachProfileScreen(
      fullname: data['fullName'],
      gender: data['gender'],
      image: data['image'],
      isVerified: data['isVerified'],
      location: data['location'],
      specialties: data['specialties'],
      yearsOfExperience: data['yearsOfExperience'],
    );
  }
}

class UserChatListRoute extends GoRouteData with $UserChatListRoute {
  const UserChatListRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => ChatListScreen();
}

class UserChatRoute extends GoRouteData with $UserChatRoute {
  const UserChatRoute({required this.chatId});
  final String chatId;
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      ChatScreen(chatId: chatId);
}

class UserVoiceCallRoute extends GoRouteData with $UserVoiceCallRoute {
  const UserVoiceCallRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => VoiceCallScreen();
}

class UserVideoCallRoute extends GoRouteData with $UserVideoCallRoute {
  const UserVideoCallRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => VideoCallScreen();
}

class UserCallHistoryRoute extends GoRouteData with $UserCallHistoryRoute {
  const UserCallHistoryRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => CallHistoryBloc(callRepository: sl()),
      child: CallHistoryScreen(),
    );
  }
}
