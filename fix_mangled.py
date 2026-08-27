import os
import re

files_to_fix = [
    'lib/features/calls/presentation/widgets/call_history_tile.dart',
    'lib/features/calls/bloc/call_bloc/call_bloc.dart',
    'lib/features/home/presentation/section/missed_call_section.dart',
    'lib/features/chats/presentation/widgets/chat_screen_header.dart'
]

routes = ['VoiceCallRoute', 'VideoCallRoute', 'ChatRoute', 'ChatListRoute', 'CallHistoryRoute', 'CoachProfileRoute']

for filepath in files_to_fix:
    with open(filepath, 'r') as f:
        content = f.read()
    
    # We want to replace:
    # AppConfig.userType == UserType.user ? const User(AppConfig.userType == UserType.user ? UserVoiceCallRoute().push(...) : CoachVoiceCallRoute().push(...)) : const Coach(AppConfig.userType == UserType.user ? UserVoiceCallRoute().push(...) : CoachVoiceCallRoute().push(...))
    # with:
    # AppConfig.userType == UserType.user ? const UserVoiceCallRoute().push(...) : const CoachVoiceCallRoute().push(...)
    
    # Let's just use regex to clean it up.
    # The pattern is: AppConfig.userType == UserType.user \? (const )?User\(AppConfig\.userType == UserType\.user \? (User[A-Za-z]+)\((.*?)\)\.(push|go|pushReplacement)\((.*?)\) : (Coach[A-Za-z]+)\((.*?)\)\.(push|go|pushReplacement)\((.*?)\)\) : (const )?Coach\(AppConfig\.userType == UserType\.user \? (User[A-Za-z]+)\((.*?)\)\.(push|go|pushReplacement)\((.*?)\) : (Coach[A-Za-z]+)\((.*?)\)\.(push|go|pushReplacement)\((.*?)\)\)
    # Actually, simpler:
    # Just git checkout these files, and run the right script again!
    
    pass

import subprocess
for f in files_to_fix:
    subprocess.run(['git', 'checkout', f])
