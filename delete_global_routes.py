import re

with open('lib/router/router.dart', 'r') as f:
    content = f.read()

# I will find the position of the first one to delete and slice the string
idx = content.find("@TypedGoRoute<CoachProfileRootRoute>(path: '/coach-profile')")
if idx != -1:
    content = content[:idx]

# Wait, `...$appRoutes` is still in the router routes list!
# Let's remove `...$appRoutes` because there are no more top-level TypedGoRoutes generated in router.dart
# Wait, SplashRoute, UserTypeSelectionRoute, DailyChallengeRoute, WeeklyChallengeRoute, NotificationRoute
# are STILL in router.dart!
# But those are explicitly listed as `$splashRoute`, `$userTypeSelectionRoute`, etc.
# Wait, $appRoutes contains ALL top-level routes!
# So if I include $splashRoute AND ...$appRoutes, it's a duplicate!
# Let me look at how I constructed routes:
content = content.replace("        ...$appRoutes,\n", "")

with open('lib/router/router.dart', 'w') as f:
    f.write(content)

