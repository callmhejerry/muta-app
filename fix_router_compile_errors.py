import re

with open('lib/router/router.dart', 'r') as f:
    content = f.read()

# 1. Remove the hide $appRoutes for user_profile and subscription
content = content.replace("export '../features/user_profile/presentation/user_profile_routes.dart' hide $appRoutes;", "export '../features/user_profile/presentation/user_profile_routes.dart';")
content = content.replace("export '../features/subscription/presentation/subscription_route.dart' hide $appRoutes;", "export '../features/subscription/presentation/subscription_route.dart';")

# 2. Remove the old redundant route definitions that were moved to shells.
classes_to_remove = [
    'DailyChallengeRoute',
    'WeeklyChallengeRoute',
    'NotificationRoute',
    'CoachProfileRootRoute',
    'ChatListRootRoute',
    'ChatRootRoute',
    'VoiceCallRoute',
    'VideoCallRoute',
    'CallHistoryRootRoute'
]

for cls in classes_to_remove:
    # Pattern to match the TypedGoRoute annotation and the class definition until the end bracket
    pattern = r'@TypedGoRoute<.*?>\([^)]*\)\s*class\s+' + cls + r'\b.*?\}'
    content = re.sub(pattern, '', content, flags=re.DOTALL)
    
with open('lib/router/router.dart', 'w') as f:
    f.write(content)

print("router.dart fixed")

# 3. Add import to user_shell_route.dart
with open('lib/router/user_shell_route.dart', 'r') as f:
    user_shell = f.read()

if "import 'package:muta_app/features/coach/presentation/screens/coach_profile_screen.dart';" not in user_shell:
    user_shell = "import 'package:muta_app/features/coach/presentation/screens/coach_profile_screen.dart';\n" + user_shell
    
with open('lib/router/user_shell_route.dart', 'w') as f:
    f.write(user_shell)

print("user_shell_route.dart fixed")
