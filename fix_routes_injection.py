import re

user_additions = """
    TypedGoRoute<UserCoachProfileRoute>(path: '/coach-profile'),
    TypedGoRoute<UserChatListRoute>(path: '/chat-list'),
    TypedGoRoute<UserChatRoute>(path: '/chat'),
    TypedGoRoute<UserVoiceCallRoute>(path: '/voice-call'),
    TypedGoRoute<UserVideoCallRoute>(path: '/video-call'),
    TypedGoRoute<UserCallHistoryRoute>(path: '/call-history'),
"""

coach_additions = user_additions.replace('User', 'Coach')

def inject_routes(filepath, is_user=True):
    with open(filepath, 'r') as f:
        content = f.read()
        
    additions = user_additions if is_user else coach_additions
    route_class = 'UserDependencyRouteData' if is_user else 'CoachDependencyRouteData'
    
    # We want to insert the additions just before the closing ]\n) of the routes array of the TypedShellRoute
    # It looks like:
    # @TypedShellRoute<UserDependencyRouteData>(
    #   routes: <TypedRoute<RouteData>>[
    #     ...
    #   ],
    # )
    # class UserDependencyRouteData ...
    
    # Let's just find "class UserDependencyRouteData" and then go backwards to find "],"
    idx = content.find(f"class {route_class}")
    if idx != -1:
        bracket_idx = content.rfind("]", 0, idx)
        if bracket_idx != -1:
            # check if it already has the routes
            if 'UserChatRoute' not in content[max(0, bracket_idx-500):bracket_idx] and 'CoachChatRoute' not in content[max(0, bracket_idx-500):bracket_idx]:
                content = content[:bracket_idx] + additions + content[bracket_idx:]
                
    with open(filepath, 'w') as f:
        f.write(content)

inject_routes('lib/router/user_shell_route.dart', True)
inject_routes('lib/router/coach_shell_route.dart', False)

