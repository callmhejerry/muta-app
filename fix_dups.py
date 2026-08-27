import re

with open('lib/router/coach_shell_route.dart', 'r') as f:
    content = f.read()

# Remove the duplicate CoachChatListRoute at the bottom (lines 327-331)
content = re.sub(r'class CoachChatListRoute extends GoRouteData with \$CoachChatListRoute \{\n.*?\}\n\n', '', content, flags=re.DOTALL)

with open('lib/router/coach_shell_route.dart', 'w') as f:
    f.write(content)


with open('lib/router/router.dart', 'r') as f:
    router = f.read()

exports = """export '../features/user_profile/presentation/user_profile_routes.dart';
export '../features/subscription/presentation/subscription_route.dart';
"""
if "export '../features/user_profile/presentation/user_profile_routes.dart';" not in router:
    router = exports + router

with open('lib/router/router.dart', 'w') as f:
    f.write(router)

