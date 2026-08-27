import sys

for filename in ['lib/router/user_shell_route.dart', 'lib/router/coach_shell_route.dart']:
    with open(filename, 'r') as f:
        content = f.read()
    
    if "import 'package:muta_app/router/router.dart';" not in content:
        content = "import 'package:muta_app/router/router.dart';\n" + content
        with open(filename, 'w') as f:
            f.write(content)
