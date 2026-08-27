import re

# 1. Modify subscription_route.dart
with open('lib/features/subscription/presentation/subscription_route.dart', 'r') as f:
    sub_routes = f.read()

annotation_pattern = r'(@TypedGoRoute<PremuimNoticeRoute>\([\s\S]*?\]\s*\))'
match = re.search(annotation_pattern, sub_routes)
sub_annotation = match.group(1) if match else ''

sub_routes = re.sub(annotation_pattern, '', sub_routes)
sub_routes = re.sub(r'List<RouteBase> get subscriptionRoutes => \$appRoutes;', '', sub_routes)

with open('lib/features/subscription/presentation/subscription_route.dart', 'w') as f:
    f.write(sub_routes)

# 2. Add them to user_shell_route.dart
with open('lib/router/user_shell_route.dart', 'r') as f:
    user_shell = f.read()

# I also need to get the user_profile annotation which was removed by refactor_nested_routes.py!
# Wait, I already removed it from user_profile_routes.dart and didn't save it!
# I will recreate it manually.

up_annotation = """
    TypedGoRoute<UserProfileRoute>(
      path: '/user-profile',
      routes: <TypedGoRoute<GoRouteData>>[
        TypedGoRoute<PersonalOverviewRoute>(path: 'personal-overview'),
        TypedGoRoute<AccountSettingRoute>(
          path: 'account-setting',
          routes: <TypedGoRoute<GoRouteData>>[
             TypedGoRoute<PhoneNumberVerificationRoute>(path: 'phone-number-verification'),
          ],
        ),
        TypedGoRoute<AnalysisRoute>(path: 'analysis-screen'),
        TypedGoRoute<SupportRoute>(path: 'support'),
        TypedGoRoute<NotificationSettingRoute>(path: 'notfication-setting'),
        TypedGoRoute<SecurityRoute>(
          path: 'security-screen',
          routes: <TypedGoRoute<GoRouteData>>[
            TypedGoRoute<ChangePasswordRoute>(path: 'change-password'),
          ],
        ),
      ]
    ),
"""

# Modify sub_annotation to just start with TypedGoRoute since it's in the list
if sub_annotation.startswith('@TypedGoRoute'):
    sub_annotation = sub_annotation[1:] # remove @

# I also need to bring DietDetailsRoute, WorkoutDetailsRoute, etc. from router.dart.
# Wait, instead of manually typing them out, I will just append them.

other_routes = """
    TypedGoRoute<ViewWorkoutPlansRoute>(path: '/view-workout-plan'),
    TypedGoRoute<ViewAllDietRoute>(path: '/all-diet'),
    TypedGoRoute<ViewRecommendedDietplanRoute>(path: '/view-recommended-dietplan'),
    TypedGoRoute<ViewRecommededWorkoutPlanRoute>(path: '/view-recommended-workoutplan'),
    TypedGoRoute<WorkoutCategoryRoute>(path: '/workout-category'),
    TypedGoRoute<DietCategoryRoute>(path: '/diet-category'),
    TypedGoRoute<WorkoutDetailsRoute>(path: '/workout-details'),
    TypedGoRoute<DietDetailsRoute>(path: '/diet-details'),
    TypedGoRoute<DailyChallengeRoute>(path: '/daily-challenge'),
    TypedGoRoute<WeeklyChallengeRoute>(path: '/weekly-challenge'),
"""

# We need to insert these inside the routes list of UserDependencyRouteData!
# UserDependencyRouteData starts around:
# @TypedShellRoute<UserDependencyRouteData>(
#   routes: [
#     TypedShellRoute<UserShellRouteData>( ... ),
#   ]
# )

def insert_into_routes(content, marker, new_text):
    idx = content.find(marker)
    if idx != -1:
        # insert right after the marker
        return content[:idx + len(marker)] + new_text + content[idx + len(marker):]
    return content

insertion_marker = "TypedShellRoute<UserShellRouteData>(\n      routes: ["
# Wait, I want to insert it in UserDependencyRouteData's routes, NOT UserShellRouteData's routes!
# So insert it after `TypedShellRoute<UserShellRouteData>( ... ),`
# Actually it's easier to just do a regex replace.
pattern = r'(TypedShellRoute<UserShellRouteData>\([\s\S]*?\),)'
replacement = r'\1\n' + up_annotation + '\n' + sub_annotation + ',\n' + other_routes
user_shell = re.sub(pattern, replacement, user_shell)

# Now, add imports to user_shell_route.dart
imports = """
import 'package:muta_app/features/user_profile/presentation/user_profile_routes.dart';
import 'package:muta_app/features/subscription/presentation/subscription_route.dart';
"""
user_shell = imports + user_shell

with open('lib/router/user_shell_route.dart', 'w') as f:
    f.write(user_shell)

