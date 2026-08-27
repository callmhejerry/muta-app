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
        content = content.replace("TypedGoRoute<DietRoute>(path: '/diet-screen'),", "TypedGoRoute<DietRoute>(path: '/diet-screen')," + additions)
            
    with open(filepath, 'w') as f:
        f.write(content)

inject_after_diet('lib/router/user_shell_route.dart', True)
inject_after_diet('lib/router/coach_shell_route.dart', False)

