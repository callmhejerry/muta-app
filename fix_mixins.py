import re

routes = [
    'CoachProfileRoute',
    'ChatListRoute',
    'ChatRoute',
    'VoiceCallRoute',
    'VideoCallRoute',
    'CallHistoryRoute'
]

def fix_mixins(filepath, prefix):
    with open(filepath, 'r') as f:
        content = f.read()
    
    for route in routes:
        class_name = f"{prefix}{route}"
        # We look for `class UserChatRoute extends GoRouteData {`
        # and replace with `class UserChatRoute extends GoRouteData with $UserChatRoute {`
        
        # In case we already have it (or part of it), let's just make sure it's clean:
        pattern = r'class ' + class_name + r' extends GoRouteData\s*\{'
        replacement = f'class {class_name} extends GoRouteData with ${class_name} {{'
        
        content = re.sub(pattern, replacement, content)
        
    with open(filepath, 'w') as f:
        f.write(content)

fix_mixins('lib/router/user_shell_route.dart', 'User')
fix_mixins('lib/router/coach_shell_route.dart', 'Coach')
