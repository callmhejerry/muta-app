import os
import glob

def process_file(filepath):
    with open(filepath, 'r') as f:
        content = f.read()
    
    if '@Freezed' in content or '@freezed' in content:
        # replace 'class Name with' with 'abstract class Name with'
        # but only if it's not already abstract
        import re
        
        # Regex to find classes that are NOT abstract but have `with _$Name`
        new_content = re.sub(r'(?<!abstract\s)class (\w+) with _\$\1', r'abstract class \1 with _$\1', content)
        
        if new_content != content:
            with open(filepath, 'w') as f:
                f.write(new_content)
            print(f"Fixed {filepath}")

# Find all dart files in lib/features
for root, dirs, files in os.walk('lib/features'):
    for file in files:
        if file.endswith('.dart') and not file.endswith('.freezed.dart') and not file.endswith('.g.dart'):
            process_file(os.path.join(root, file))

