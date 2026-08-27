import re

# 1. Modify user_profile_routes.dart
with open('lib/features/user_profile/presentation/user_profile_routes.dart', 'r') as f:
    up_routes = f.read()

# We need to capture the annotation for UserProfileRoute
annotation_pattern = r'(@TypedGoRoute<UserProfileRoute>\([\s\S]*?\]\s*\))'
match = re.search(annotation_pattern, up_routes)
up_annotation = match.group(1) if match else ''

# Remove the annotation from the file
up_routes = re.sub(annotation_pattern, '', up_routes)
# Also remove the get userProfileRoutes line
up_routes = re.sub(r'List<RouteBase> get userProfileRoutes => \$appRoutes;', '', up_routes)

with open('lib/features/user_profile/presentation/user_profile_routes.dart', 'w') as f:
    f.write(up_routes)


# 2. Modify subscription_route.dart
with open('lib/features/subscription/presentation/subscription_route.dart', 'r') as f:
    sub_routes = f.read()
    
# It probably has @TypedGoRoute<SubscriptionRoute> or similar. Let's just find all TypedGoRoutes and remove them.
# Wait, let's just grep for it first.
