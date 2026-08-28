import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../coach_app/routes/coach_app_routes.dart';
import '../screens/video_call_screen.dart';
import '../screens/voice_call_screen.dart';

const coachVideoCallRoute = TypedGoRoute<CoachVideoCallRoute>(
  path: '/coach/video-call',
);

const coachVoiceCallRoute = TypedGoRoute<CoachVoiceCallRoute>(
  path: '/coach/voice-call',
);

class CoachVoiceCallRoute extends GoRouteData with $CoachVoiceCallRoute {
  const CoachVoiceCallRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => VoiceCallScreen();
}

class CoachVideoCallRoute extends GoRouteData with $CoachVideoCallRoute {
  const CoachVideoCallRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => VideoCallScreen();
}
