import re

missing_additions = """
    TypedGoRoute<CoachCoachProfileRoute>(path: '/coach-profile'),
    TypedGoRoute<CoachChatRoute>(path: '/chat'),
    TypedGoRoute<CoachVoiceCallRoute>(path: '/voice-call'),
    TypedGoRoute<CoachVideoCallRoute>(path: '/video-call'),
"""

with open('lib/router/coach_shell_route.dart', 'r') as f:
    content = f.read()

# Add to routes array
if 'TypedGoRoute<CoachCoachProfileRoute>' not in content:
    content = content.replace("TypedGoRoute<CoachOverviewRoute>(path: '/coach-overview'),", "TypedGoRoute<CoachOverviewRoute>(path: '/coach-overview')," + missing_additions)

# Remove duplicate classes at the end of the file.
# The user had appended CoachChatListRoute and CoachCallHistoryRoute at the end of the file, which caused duplication.
# I will just regex remove any duplicates of CoachChatListRoute and CoachCallHistoryRoute.

def remove_second_occurrence(text, class_name):
    # Find all occurrences of "class {class_name}"
    parts = text.split(f"class {class_name}")
    if len(parts) > 2:
        # There's more than 1 occurrence!
        # Reconstruct keeping only the first one
        # The second occurrence is at parts[2]. We can just drop everything from the second occurrence to its closing brace?
        # Actually it's easier to just find the last occurrence if it's at the end of the file
        pass
    return text

# A simpler way: since my previous script appended ALL OF THEM at the end of coach_shell_route.dart, I can just find the place where it appended them.
# I appended them via `python3 fix_nested_routes_properly.py`. The classes I appended were:
# CoachCoachProfileRoute, CoachChatListRoute, CoachChatRoute, CoachVoiceCallRoute, CoachVideoCallRoute, CoachCallHistoryRoute.
# If CoachChatListRoute and CoachCallHistoryRoute are ALREADY defined higher up, I should delete the ONES HIGHER UP?
# Wait! Which ones have the correct implementation?
# Let's check which ones have the implementation.
