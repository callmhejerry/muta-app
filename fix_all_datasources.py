import os
import re

directories = ['lib/features/home/data', 'lib/features/diet/data', 'lib/features/workout_plans/data', 'lib/features/coach/data']

replacements = {
    "DailyChallengeResponseDto.fromJson": "DailyChallengeResponseDto.fromCustomJson",
    "WeeklyChallengeResponseDto.fromJson": "WeeklyChallengeResponseDto.fromCustomJson",
    "ChallengeResultDto.fromJson": "ChallengeResultDto.fromCustomJson",
    "HealthNuggetDto.fromJson": "HealthNuggetDto.fromCustomJson",
    "DietResponseDto.fromJson": "DietResponseDto.fromCustomJson",
    "ActiveDietResponseDto.fromJson": "ActiveDietResponseDto.fromCustomJson",
    "MealPlanResponseDto.fromJson": "MealPlanResponseDto.fromCustomJson",
}

for root, dirs, files in os.walk('lib/features'):
    for file in files:
        if file.endswith('.dart') and not file.endswith('.freezed.dart') and not file.endswith('.g.dart'):
            filepath = os.path.join(root, file)
            with open(filepath, 'r') as f:
                content = f.read()
            
            new_content = content
            for old, new in replacements.items():
                # Don't replace inside the model definition itself for the exact factory declaration
                # But it's easier to just replace all, and then we might have replaced `factory DailyChallengeResponseDto.fromCustomJson(Map<String, dynamic> json) => _$DailyChallengeResponseDtoFromJson(json);`
                pass
                
            # Let's do it safer:
            for old, new in replacements.items():
                if old in new_content:
                    # Replace all except `factory XXX.fromJson`
                    # Regex negative lookbehind doesn't support variable length, so let's just replace all and revert the factory one
                    new_content = new_content.replace(old, new)
                    
                    class_name = old.split('.')[0]
                    # revert `factory ClassName.fromCustomJson(` to `factory ClassName.fromJson(`
                    new_content = new_content.replace(f"factory {class_name}.fromCustomJson", f"factory {class_name}.fromJson")
                    
            if new_content != content:
                with open(filepath, 'w') as f:
                    f.write(new_content)
                print(f"Fixed usages in {filepath}")

