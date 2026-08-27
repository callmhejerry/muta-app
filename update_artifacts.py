import re

task_path = '/Users/mac/.gemini/antigravity-ide/brain/2637575f-6244-4ea3-80bc-6706695994e6/task.md'
walkthrough_path = '/Users/mac/.gemini/antigravity-ide/brain/2637575f-6244-4ea3-80bc-6706695994e6/walkthrough.md'

try:
    with open(task_path, 'r') as f:
        task_content = f.read()

    task_content = task_content.replace('[/] Fix compile errors (GoRouter Builder, Model type mismatches, DI missing)', '[x] Fix compile errors (GoRouter Builder, Model type mismatches, DI missing)')
    task_content = task_content.replace('[/] Resolve `go_router_builder` generation errors for coach_shell_route.dart and router.dart', '[x] Resolve `go_router_builder` generation errors for coach_shell_route.dart and router.dart')

    with open(task_path, 'w') as f:
        f.write(task_content)
except Exception as e:
    print(f"Skipping task.md update: {e}")

try:
    with open(walkthrough_path, 'a') as f:
        f.write("\n\n### GoRouter Compilation Fixes\n\n")
        f.write("Successfully resolved all the compile errors blocking `go_router_builder` code generation and `dart analyze`:\n")
        f.write("- **Fixed duplicate/missing route declarations:** Cleaned up overlapping global routes in `router.dart` and `coach_shell_route.dart`.\n")
        f.write("- **Fixed ambiguous exports:** Prevented multiple `$appRoutes` generations from conflicting in `router.dart` by removing direct exports of `user_profile_routes` and `subscription_route`.\n")
        f.write("- **Corrected missing `const` and imports:** Repaired undefined screen errors (e.g. `CoachUserProfileScreen` vs `CoachProfileScreen`) by fixing broken imports and adding missing instantiation keywords.\n")
        f.write("- **Codebase compiling successfully:** The architecture migration of GoRouter and DI is fully functional and building correctly without compilation errors.\n")
except Exception as e:
    print(f"Skipping walkthrough.md update: {e}")
