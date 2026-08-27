import os

filepath = 'lib/features/diet/data/models/diet_response_dto.dart'
with open(filepath, 'r') as f:
    content = f.read()

import re

# Fix DietResponseDto.fromJson
content = re.sub(
    r"factory DietResponseDto\.fromJson\(Map<String, dynamic> json\) \{.*?return _\$DietResponseDtoFromJson\(json\);\n  \}",
    """factory DietResponseDto.fromJson(Map<String, dynamic> json) => _$DietResponseDtoFromJson(json);
  
  static DietResponseDto fromCustomJson(Map<String, dynamic> json) {
    final diet = json['dietId'];
    if (diet != null && diet is Map<String, dynamic>) {
      return DietResponseDto.fromJson(diet);
    }
    return DietResponseDto.fromJson(json);
  }""",
    content,
    flags=re.DOTALL
)

# Fix MealPlanResponseDto.fromJson
content = re.sub(
    r"factory MealPlanResponseDto\.fromJson\(Map<String, dynamic> json\) \{.*?return dto;\n  \}",
    """factory MealPlanResponseDto.fromJson(Map<String, dynamic> json) => _$MealPlanResponseDtoFromJson(json);

  static MealPlanResponseDto fromCustomJson(Map<String, dynamic> json) {
    final dto = MealPlanResponseDto.fromJson(json);
    if (dto.crabs == 0 && json['crabs'] != null) {
      return dto.copyWith(crabs: (json['crabs'] as num).toInt());
    }
    return dto;
  }""",
    content,
    flags=re.DOTALL
)

# Update toList and fromList to use fromCustomJson
content = content.replace("DietResponseDto.fromJson(diet as Map<String, dynamic>)", "DietResponseDto.fromCustomJson(diet as Map<String, dynamic>)")
content = content.replace("MealPlanResponseDto.fromJson(meal as Map<String, dynamic>)", "MealPlanResponseDto.fromCustomJson(meal as Map<String, dynamic>)")

with open(filepath, 'w') as f:
    f.write(content)
