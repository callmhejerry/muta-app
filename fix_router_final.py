import re

with open('lib/router/router.dart', 'r') as f:
    content = f.read()

# Replace the giant global routes array with our clean one!
# Actually I will just replace from `final _rootNavigatorKey` downwards.
replacement = """
import 'package:muta_app/router/coach_shell_route.dart';
import 'package:muta_app/router/user_shell_route.dart';
import 'package:muta_app/features/user_profile/presentation/user_profile_routes.dart' as user_profile;
import 'package:muta_app/features/subscription/presentation/subscription_route.dart' as subscription;

final _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

@TypedGoRoute<SplashRoute>(path: '/')
class SplashRoute extends GoRouteData with $SplashRoute {
  const SplashRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const SplashScreen();
}

@TypedGoRoute<UserTypeSelectionRoute>(path: '/user-type-selection')
class UserTypeSelectionRoute extends GoRouteData with $UserTypeSelectionRoute {
  const UserTypeSelectionRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const UserTypeSelectionScreen();
}

@TypedGoRoute<DailyChallengeRoute>(path: '/daily-challenge')
class DailyChallengeRoute extends GoRouteData with $DailyChallengeRoute {
  const DailyChallengeRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      DailyChallengeScreen();
}

@TypedGoRoute<WeeklyChallengeRoute>(path: '/weekly-challenge')
class WeeklyChallengeRoute extends GoRouteData with $WeeklyChallengeRoute {
  const WeeklyChallengeRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      WeeklyChallengeScreen();
}

@TypedGoRoute<NotificationRoute>(path: '/notification')
class NotificationRoute extends GoRouteData with $NotificationRoute {
  const NotificationRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const NotificationScreen();
}

final router = GoRouter(
  navigatorKey: _rootNavigatorKey,
  debugLogDiagnostics: true,
  initialLocation: '/',
  routes: [
    $splashRoute,
    $userTypeSelectionRoute,
    $dailyChallengeRoute,
    $weeklyChallengeRoute,
    $notificationRoute,
    $userDependencyRouteData,
    $coachDependencyRouteData,
    ...authRoutes,
    ...onboardingRoutes,
    ...user_profile.$appRoutes,
    ...subscription.$appRoutes,
  ],
  redirect: redirectLogic,
);
"""

# Let's replace everything from `final _rootNavigatorKey` down to the end of the file.
idx = content.find("final _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');")
if idx != -1:
    content = content[:idx] + replacement

with open('lib/router/router.dart', 'w') as f:
    f.write(content)

