import re

def add_typed_route(file_path):
    with open(file_path, 'r') as f:
        content = f.read()

    # Find all classes that extend GoRouteData
    class_pattern = r'class\s+([A-Za-z0-9_]+)\s+extends\s+GoRouteData'
    classes = re.findall(class_pattern, content)

    for cls in classes:
        # Generate a path from the class name (e.g. PremuimNoticeRoute -> /premuim-notice)
        base_name = cls.replace('Route', '')
        # Convert camelCase/PascalCase to kebab-case
        path_name = re.sub(r'(?<!^)(?=[A-Z])', '-', base_name).lower()
        path = f"/{path_name}"
        
        # Check if it already has @TypedGoRoute
        if f'class {cls} ' in content:
            idx = content.find(f'class {cls} ')
            if idx != -1:
                # check previous characters
                prev_text = content[max(0, idx-50):idx]
                if '@TypedGoRoute' not in prev_text:
                    # Add it
                    content = content[:idx] + f"@TypedGoRoute<{cls}>(path: '{path}')\n" + content[idx:]

    with open(file_path, 'w') as f:
        f.write(content)

add_typed_route('lib/features/subscription/presentation/subscription_route.dart')
add_typed_route('lib/features/user_profile/presentation/user_profile_routes.dart')

# Also fix router.dart to export hide $appRoutes for them again
with open('lib/router/router.dart', 'r') as f:
    router_content = f.read()

router_content = router_content.replace(
    "export '../features/user_profile/presentation/user_profile_routes.dart';", 
    "export '../features/user_profile/presentation/user_profile_routes.dart' hide $appRoutes;"
)
router_content = router_content.replace(
    "export '../features/subscription/presentation/subscription_route.dart';", 
    "export '../features/subscription/presentation/subscription_route.dart' hide $appRoutes;"
)

# And add them to the global routes array in router.dart
if '...userProfileRoutes' not in router_content:
    router_content = router_content.replace(
        "...authRoutes,",
        "...authRoutes,\n        ...userProfileRoutes,\n        ...subscriptionRoutes,"
    )

with open('lib/router/router.dart', 'w') as f:
    f.write(router_content)

