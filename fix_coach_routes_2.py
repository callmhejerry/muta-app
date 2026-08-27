import re

missing_additions = """
    TypedGoRoute<CoachCoachProfileRoute>(path: '/coach-profile'),
    TypedGoRoute<CoachChatRoute>(path: '/chat'),
    TypedGoRoute<CoachVoiceCallRoute>(path: '/voice-call'),
    TypedGoRoute<CoachVideoCallRoute>(path: '/video-call'),
"""

with open('lib/router/coach_shell_route.dart', 'r') as f:
    content = f.read()

content = content.replace("TypedGoRoute<CoachOverviewRoute>(path: '/coach-overview'),", "TypedGoRoute<CoachOverviewRoute>(path: '/coach-overview'),\n" + missing_additions)

with open('lib/router/coach_shell_route.dart', 'w') as f:
    f.write(content)
