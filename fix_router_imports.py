with open('lib/router/router.dart', 'r') as f:
    content = f.read()

# Replace the imports
content = content.replace(
    "import 'package:muta_app/features/user_profile/presentation/user_profile_routes.dart';",
    "import 'package:muta_app/features/user_profile/presentation/user_profile_routes.dart' as user_profile_routes;"
)
content = content.replace(
    "import 'package:muta_app/features/subscription/presentation/subscription_route.dart';",
    "import 'package:muta_app/features/subscription/presentation/subscription_route.dart' as subscription_routes;"
)

# Replace the variables
content = content.replace("...userProfileRoutes,", "...user_profile_routes.$appRoutes,")
content = content.replace("...subscriptionRoutes,", "...subscription_routes.$appRoutes,")

with open('lib/router/router.dart', 'w') as f:
    f.write(content)
