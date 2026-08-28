import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../locator.dart';
import '../../../../user_app/route/user_app_route.dart';
import '../../bloc/call_history_bloc/call_history_bloc.dart';
import '../screens/call_history_screen.dart';
import '../screens/video_call_screen.dart';
import '../screens/voice_call_screen.dart';

const userVoiceCallRoute = TypedGoRoute<UserVoiceCallRoute>(
  path: '/user/voice-call',
);
const userVideoCallRoute = TypedGoRoute<UserVideoCallRoute>(
  path: '/user/video-call',
);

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

const userCallHistory = TypedGoRoute<UserCallHistoryRoute>(
  path: '/user/call-history',
);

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
