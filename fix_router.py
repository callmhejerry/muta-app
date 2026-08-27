import re

with open('lib/router/router.dart', 'r') as f:
    content = f.read()

# replace $coachShellRouteData with $coachDependencyRouteData
content = content.replace('$coachShellRouteData', '$coachDependencyRouteData')
content = content.replace('$userShellRouteData', '$userDependencyRouteData')

# remove ...userProfileRoutes and ...subscriptionRoutes
content = re.sub(r'\s*\.\.\.userProfileRoutes,\n', '\n', content)
content = re.sub(r'\s*\.\.\.subscriptionRoutes,\n', '\n', content)

with open('lib/router/router.dart', 'w') as f:
    f.write(content)
