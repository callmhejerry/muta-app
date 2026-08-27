import os

filepath = '/Users/mac/.gemini/antigravity-ide/brain/2637575f-6244-4ea3-80bc-6706695994e6/task.md'
with open(filepath, 'r') as f:
    content = f.read()

content = content.replace("- `[/]` Fix all resulting compilation errors from `build_runner`.", "- `[x]` Fix all resulting compilation errors from `build_runner`.")
content = content.replace("- `[ ]` Run Phase 3 integration testing", "- `[/]` Run Phase 3 integration testing")

with open(filepath, 'w') as f:
    f.write(content)

