user_routes = """
class UserCoachProfileRoute extends GoRouteData {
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

class UserChatListRoute extends GoRouteData {
  const UserChatListRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => ChatListScreen();
}

class UserChatRoute extends GoRouteData {
  const UserChatRoute({required this.chatId});
  final String chatId;
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      ChatScreen(chatId: chatId);
}

class UserVoiceCallRoute extends GoRouteData {
  const UserVoiceCallRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => VoiceCallScreen();
}

class UserVideoCallRoute extends GoRouteData {
  const UserVideoCallRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => VideoCallScreen();
}

class UserCallHistoryRoute extends GoRouteData {
  const UserCallHistoryRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => CallHistoryBloc(callRepository: sl()),
      child: CallHistoryScreen(),
    );
  }
}
"""

coach_routes = user_routes.replace('User', 'Coach')

with open('lib/router/user_shell_route.dart', 'r') as f:
    user_content = f.read()
    
with open('lib/router/coach_shell_route.dart', 'r') as f:
    coach_content = f.read()

# I also need to add them to the UserDependencyRouteData routes!
user_additions = """
    TypedGoRoute<UserCoachProfileRoute>(path: '/coach-profile'),
    TypedGoRoute<UserChatListRoute>(path: '/chat-list'),
    TypedGoRoute<UserChatRoute>(path: '/chat'),
    TypedGoRoute<UserVoiceCallRoute>(path: '/voice-call'),
    TypedGoRoute<UserVideoCallRoute>(path: '/video-call'),
    TypedGoRoute<UserCallHistoryRoute>(path: '/call-history'),
"""

coach_additions = user_additions.replace('User', 'Coach')

user_content = user_content.replace(
    "TypedGoRoute<WeeklyChallengeRoute>(path: '/weekly-challenge'),", 
    "TypedGoRoute<WeeklyChallengeRoute>(path: '/weekly-challenge'),\n" + user_additions
)
user_content += "\n" + user_routes
# add necessary imports
user_content = """import 'package:muta_app/features/coach_profile/presentation/screens/coach_profile_screen.dart';
import 'package:muta_app/features/chats/presentation/screens/chat_list_screen.dart';
import 'package:muta_app/features/chats/presentation/screens/chat_screen.dart';
import 'package:muta_app/features/calls/presentation/screens/voice_call_screen.dart';
import 'package:muta_app/features/calls/presentation/screens/video_call_screen.dart';
import 'package:muta_app/features/calls/presentation/screens/call_history_screen.dart';
import 'package:muta_app/features/calls/bloc/call_history_bloc/call_history_bloc.dart';
""" + user_content

# for coach, we need to find the last route in CoachDependencyRouteData
# CoachDependencyRouteData ends with TypedGoRoute<CoachUserProfileRoute>(...)
# let's just use regex to insert it before ]\n)
import re
coach_content = re.sub(r'(\]\n\)\nclass CoachDependencyRouteData)', coach_additions + r'\n\1', coach_content)
coach_content += "\n" + coach_routes
coach_content = """import 'package:muta_app/features/coach_profile/presentation/screens/coach_profile_screen.dart';
import 'package:muta_app/features/chats/presentation/screens/chat_list_screen.dart';
import 'package:muta_app/features/chats/presentation/screens/chat_screen.dart';
import 'package:muta_app/features/calls/presentation/screens/voice_call_screen.dart';
import 'package:muta_app/features/calls/presentation/screens/video_call_screen.dart';
import 'package:muta_app/features/calls/presentation/screens/call_history_screen.dart';
import 'package:muta_app/features/calls/bloc/call_history_bloc/call_history_bloc.dart';
""" + coach_content

with open('lib/router/user_shell_route.dart', 'w') as f:
    f.write(user_content)
    
with open('lib/router/coach_shell_route.dart', 'w') as f:
    f.write(coach_content)
