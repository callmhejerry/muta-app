import os
import re

files_to_fix = [
    'lib/features/home/data/models/daily_challenge_response_dto.dart',
    'lib/features/home/data/models/weekly_challenge_response_dto.dart',
    'lib/features/home/data/models/challenge_result_dto.dart',
    'lib/features/home/data/models/health_nugget_dto.dart'
]

for filepath in files_to_fix:
    with open(filepath, 'r') as f:
        content = f.read()

    match = re.search(r'factory ([a-zA-Z0-9]+)\.fromJson\(Map<String, dynamic> json\) \{', content)
    if match:
        c_name = match.group(1)
        
        # Replace the factory definition
        content = re.sub(
            r'factory ' + c_name + r'\.fromJson\(Map<String, dynamic> json\) \{',
            f'factory {c_name}.fromJson(Map<String, dynamic> json) => _${c_name}FromJson(json);\n\n  static {c_name} fromCustomJson(Map<String, dynamic> json) {{',
            content
        )
        
        # Find where this class is used to instantiate and replace with fromCustomJson (if any)
        # Not doing it generically, just specific to the files
        with open(filepath, 'w') as f:
            f.write(content)

