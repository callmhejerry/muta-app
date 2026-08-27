with open('lib/router/coach_shell_route.dart', 'r') as f:
    content = f.read()

content = content.replace(
    "import 'package:muta_app/features/user_profile/presentation/screens/coach_profile_screen.dart';", 
    "import 'package:muta_app/features/coach/presentation/screens/coach_profile_screen.dart';"
)

with open('lib/router/coach_shell_route.dart', 'w') as f:
    f.write(content)
