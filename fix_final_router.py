import re

with open('lib/router/coach_shell_route.dart', 'r') as f:
    coach_content = f.read()

# Remove duplicate CoachCallHistoryRoute if it exists
if coach_content.count("class CoachCallHistoryRoute extends GoRouteData") > 1:
    idx = coach_content.rfind("class CoachCallHistoryRoute extends GoRouteData")
    coach_content = coach_content[:idx]

with open('lib/router/coach_shell_route.dart', 'w') as f:
    f.write(coach_content)
    
