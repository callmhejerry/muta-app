import re

missing_routes = """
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
"""

with open('lib/router/router.dart', 'r') as f:
    router_content = f.read()
    
# Append them at the end of router.dart before the last brace or just at the end.
router_content += "\n" + missing_routes

# Make sure they are in the routes array
if 'TypedGoRoute<NotificationRoute>' not in router_content:
    router_content = router_content.replace(
        "...onboardingRoutes,",
        "...onboardingRoutes,\n        $dailyChallengeRoute,\n        $weeklyChallengeRoute,\n        $notificationRoute,"
    )

with open('lib/router/router.dart', 'w') as f:
    f.write(router_content)

# And remove the references to WeeklyChallengeRoute and NotificationRoute in user_shell_route.dart and coach_shell_route.dart
def clean_shell(filepath):
    with open(filepath, 'r') as f:
        content = f.read()
    # Remove TypedGoRoute for DailyChallenge, WeeklyChallenge, Notification
    content = re.sub(r'TypedGoRoute<DailyChallengeRoute>\(path: \'/daily-challenge\'\),?\n?', '', content)
    content = re.sub(r'TypedGoRoute<WeeklyChallengeRoute>\(path: \'/weekly-challenge\'\),?\n?', '', content)
    content = re.sub(r'TypedGoRoute<NotificationRoute>\(path: \'/notification\'\),?\n?', '', content)
    with open(filepath, 'w') as f:
        f.write(content)

clean_shell('lib/router/user_shell_route.dart')
clean_shell('lib/router/coach_shell_route.dart')

