import os
import re

routes_to_replace = {
    'VoiceCallRoute': 'VoiceCallRoute',
    'VideoCallRoute': 'VideoCallRoute',
    'ChatRootRoute': 'ChatRoute', 
    'ChatListRootRoute': 'ChatListRoute',
    'CallHistoryRootRoute': 'CallHistoryRoute',
    'CoachProfileRootRoute': 'CoachProfileRoute',
}

def process_file(filepath):
    with open(filepath, 'r') as f:
        content = f.read()
        
    original = content
    
    for old_route, new_route in routes_to_replace.items():
        # Match exactly what we want to replace and nothing else
        # `const VoiceCallRoute().push(...)`
        # `ChatRootRoute(chatId: id).go(...)`
        
        # We find ALL occurrences of the old_route class instantiation
        pattern = r'(const\s+)?' + old_route + r'\((.*?)\)\.(push|go|pushReplacement)\((.*?)\)'
        def replacer(match):
            # If we've already replaced it (e.g. if the file had it multiple times in a weird way), skip
            is_const = match.group(1) or ""
            args = match.group(2)
            action = match.group(3)
            ctx = match.group(4)
            user_route = f"User{new_route}({args})"
            coach_route = f"Coach{new_route}({args})"
            
            const_str = "const " if "const" in is_const else ""
            
            # Use parenthesis to ensure it works anywhere (even without semicolon)
            return f"(AppConfig.userType == UserType.user ? {const_str}{user_route}.{action}({ctx}) : {const_str}{coach_route}.{action}({ctx}))"
            
        content = re.sub(pattern, replacer, content)
        
    if content != original:
        if "import 'package:muta_app/core/utils/app_config.dart';" not in content:
            content = "import 'package:muta_app/core/utils/app_config.dart';\n" + content
        if "" not in content:
            content = "\n" + content
            
        imports = """
import 'package:muta_app/router/user_shell_route.dart';
import 'package:muta_app/router/coach_shell_route.dart';
"""
        content = imports + content
        with open(filepath, 'w') as f:
            f.write(content)
        print(f"Updated {filepath}")

for root, _, files in os.walk('lib'):
    for file in files:
        if file.endswith('.dart') and file != 'router.dart' and 'router.g.dart' not in file and file not in ['user_shell_route.dart', 'coach_shell_route.dart']:
            process_file(os.path.join(root, file))
