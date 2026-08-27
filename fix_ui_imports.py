files_to_check = [
    'lib/features/home/presentation/section/missed_call_section.dart',
    'lib/features/home/presentation/widgets/daily_challenge_card.dart',
    'lib/features/home/presentation/widgets/weekly_challenge_card.dart',
    'lib/features/shared/service/notification_service.dart'
]

for file in files_to_check:
    with open(file, 'r') as f:
        content = f.read()
        
    if "import 'package:muta_app/router/user_shell_route.dart';" not in content:
        content = "import 'package:muta_app/router/user_shell_route.dart';\n" + content
    if "import 'package:muta_app/router/coach_shell_route.dart';" not in content:
        content = "import 'package:muta_app/router/coach_shell_route.dart';\n" + content
        
    with open(file, 'w') as f:
        f.write(content)
