import re

with open('lib/router/router.dart', 'r') as f:
    content = f.read()

routes_to_remove = [
    'CoachProfileRootRoute',
    'ChatListRootRoute',
    'ChatRootRoute',
    'VoiceCallRoute',
    'VideoCallRoute',
    'CallHistoryRootRoute'
]

for route in routes_to_remove:
    # Remove @TypedGoRoute<Route>(path: '/path')
    content = re.sub(r'@TypedGoRoute<' + route + r'>\(path:\s*\'[^\']+\'\)\s*', '', content)
    
    # Remove the class definition
    content = re.sub(r'class ' + route + r' extends GoRouteData \{[\s\S]*?\}\s*', '', content)
    
with open('lib/router/router.dart', 'w') as f:
    f.write(content)
