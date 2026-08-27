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

def inject_after_diet(filepath, is_user=True):
    with open(filepath, 'r') as f:
        content = f.read()
    
    additions = user_additions if is_user else coach_additions
    if 'TypedGoRoute<UserCoachProfileRoute>' not in content and 'TypedGoRoute<CoachCoachProfileRoute>' not in content:
        if is_user:
            content = content.replace("TypedGoRoute<UserDietRoute>(path: '/diet'),", "TypedGoRoute<UserDietRoute>(path: '/diet')," + additions)
        else:
            content = content.replace("TypedGoRoute<CoachDietRoute>(path: '/diet'),", "TypedGoRoute<CoachDietRoute>(path: '/diet')," + additions)
            
    with open(filepath, 'w') as f:
        f.write(content)

inject_after_diet('lib/router/user_shell_route.dart', True)
inject_after_diet('lib/router/coach_shell_route.dart', False)

