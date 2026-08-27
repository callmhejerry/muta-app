with open('lib/router/coach_shell_route.dart', 'r') as f:
    content = f.read()

import_str = "import 'package:muta_app/features/coach/presentation/screens/coach_profile_screen.dart';"
add_import_str = "import 'package:muta_app/features/user_profile/presentation/screens/coach_profile_screen.dart';"

content = content.replace(import_str, import_str + "\n" + add_import_str)

with open('lib/router/coach_shell_route.dart', 'w') as f:
    f.write(content)
