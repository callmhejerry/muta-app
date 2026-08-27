import re

with open('lib/router/router.dart', 'r') as f:
    lines = f.readlines()

out_lines = []
skip = False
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

import subprocess
subprocess.run(['git', 'checkout', 'lib/router/router.dart'])

with open('lib/router/router.dart', 'r') as f:
    lines = f.readlines()

for line in lines:
    if line.startswith("@TypedGoRoute"):
        # Check if the next line or this line has the class name
        # Actually it's simpler:
        pass
        
# Okay, let's just do a regex that captures the WHOLE class using bracket matching
content = "".join(lines)
for cls in classes_to_remove:
    # We want to match: @TypedGoRoute... \n class cls ... { ... }
    # Let's find the index of "class " + cls + " "
    start_idx = content.find("class " + cls)
    if start_idx != -1:
        # find the preceding @TypedGoRoute
        annotation_idx = content.rfind("@TypedGoRoute", 0, start_idx)
        # find the closing brace. We can count braces.
        brace_count = 0
        end_idx = -1
        in_class = False
        for i in range(start_idx, len(content)):
            if content[i] == '{':
                brace_count += 1
                in_class = True
            elif content[i] == '}':
                brace_count -= 1
                if in_class and brace_count == 0:
                    end_idx = i
                    break
        if end_idx != -1 and annotation_idx != -1:
            content = content[:annotation_idx] + content[end_idx+1:]

# 1. Remove the hide $appRoutes for user_profile and subscription
content = content.replace("export '../features/user_profile/presentation/user_profile_routes.dart' hide $appRoutes;", "export '../features/user_profile/presentation/user_profile_routes.dart';")
content = content.replace("export '../features/subscription/presentation/subscription_route.dart' hide $appRoutes;", "export '../features/subscription/presentation/subscription_route.dart';")

with open('lib/router/router.dart', 'w') as f:
    f.write(content)

