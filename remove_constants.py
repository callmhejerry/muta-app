import os
import re

lib_dir = "/Users/mac/development/mobile-app/muta-app/lib"

count = 0
for root, _, files in os.walk(lib_dir):
    for f in files:
        if f.endswith(".dart"):
            filepath = os.path.join(root, f)
            with open(filepath, "r") as file:
                lines = file.readlines()
            
            new_lines = []
            changed = False
            for line in lines:
                if re.match(r"^\s*static\s+const\s+(String\s+)?(name|path|coachName)\s*=\s*['\"].*?['\"]\s*;", line):
                    changed = True
                    continue
                new_lines.append(line)
                
            if changed:
                with open(filepath, "w") as file:
                    file.writelines(new_lines)
                count += 1

print(f"Removed name/path from {count} files")
