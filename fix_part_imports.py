import re

for file in ['lib/features/subscription/presentation/subscription_route.dart', 'lib/features/user_profile/presentation/user_profile_routes.dart']:
    with open(file, 'r') as f:
        content = f.read()
        
    # Remove the bad part directive
    part_str = f"part '{file.split('/')[-1].replace('.dart', '.g.dart')}';"
    content = content.replace(part_str, "")
    
    # Find the last import
    last_import_idx = content.rfind("import ")
    end_of_last_import = content.find(";", last_import_idx) + 1
    
    # Insert part directive after the last import
    content = content[:end_of_last_import] + "\n" + part_str + "\n" + content[end_of_last_import:]
    
    # Also clean up empty lines
    content = re.sub(r'\n{3,}', '\n\n', content)
    
    with open(file, 'w') as f:
        f.write(content)
