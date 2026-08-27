user_routes = """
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
"""

coach_routes = user_routes.replace('User', 'Coach')

with open('lib/router/user_shell_route.dart', 'r') as f:
    user_content = f.read()
    
with open('lib/router/coach_shell_route.dart', 'r') as f:
    coach_content = f.read()

user_additions = """
    TypedGoRoute<UserCoachProfileRoute>(path: '/coach-profile'),
    TypedGoRoute<UserChatListRoute>(path: '/chat-list'),
    TypedGoRoute<UserChatRoute>(path: '/chat'),
    TypedGoRoute<UserVoiceCallRoute>(path: '/voice-call'),
    TypedGoRoute<UserVideoCallRoute>(path: '/video-call'),
    TypedGoRoute<UserCallHistoryRoute>(path: '/call-history'),
"""

coach_additions = user_additions.replace('User', 'Coach')

if 'TypedGoRoute<UserCoachProfileRoute>' not in user_content:
    user_content = user_content.replace(
        "TypedGoRoute<WeeklyChallengeRoute>(path: '/weekly-challenge'),", 
        "TypedGoRoute<WeeklyChallengeRoute>(path: '/weekly-challenge'),\n" + user_additions
    )
    user_content += "\n" + user_routes
    
import re
if 'TypedGoRoute<CoachCoachProfileRoute>' not in coach_content and 'TypedGoRoute<CoachUserProfileRoute>' not in coach_additions:
    # coach_additions has CoachCoachProfileRoute because we replaced User with Coach
    coach_content = re.sub(r'(\]\n\)\nclass CoachDependencyRouteData)', coach_additions + r'\n\1', coach_content)
    coach_content += "\n" + coach_routes

# Also user_profile and subscription need to be properly defined? 
# Wait, user_profile_routes and subscription_route had mixin issues! 
# Let's fix those files directly!

with open('lib/features/subscription/presentation/subscription_route.dart', 'r') as f:
    sub_content = f.read()
if 'part \'subscription_route.g.dart\';' not in sub_content:
    sub_content = sub_content.replace("import 'package:go_router/go_router.dart';", "import 'package:go_router/go_router.dart';\npart 'subscription_route.g.dart';")
with open('lib/features/subscription/presentation/subscription_route.dart', 'w') as f:
    f.write(sub_content)

with open('lib/features/user_profile/presentation/user_profile_routes.dart', 'r') as f:
    up_content = f.read()
if 'part \'user_profile_routes.g.dart\';' not in up_content:
    up_content = up_content.replace("import 'package:go_router/go_router.dart';", "import 'package:go_router/go_router.dart';\npart 'user_profile_routes.g.dart';")
with open('lib/features/user_profile/presentation/user_profile_routes.dart', 'w') as f:
    f.write(up_content)

with open('lib/router/user_shell_route.dart', 'w') as f:
    f.write(user_content)
with open('lib/router/coach_shell_route.dart', 'w') as f:
    f.write(coach_content)

