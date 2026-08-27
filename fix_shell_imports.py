imports = """
import 'package:muta_app/features/chats/presentation/screens/chat_list_screen.dart';
import 'package:muta_app/features/chats/presentation/screens/chat_screen.dart';
import 'package:muta_app/features/calls/presentation/screens/voice_call_screen.dart';
import 'package:muta_app/features/calls/presentation/screens/video_call_screen.dart';
import 'package:muta_app/features/calls/presentation/screens/call_history_screen.dart';
import 'package:muta_app/features/calls/bloc/call_history_bloc/call_history_bloc.dart';
"""

def add_imports(filepath):
    with open(filepath, 'r') as f:
        content = f.read()
    if 'features/calls/presentation/screens/video_call_screen.dart' not in content:
        content = imports + content
    with open(filepath, 'w') as f:
        f.write(content)

add_imports('lib/router/user_shell_route.dart')
add_imports('lib/router/coach_shell_route.dart')
