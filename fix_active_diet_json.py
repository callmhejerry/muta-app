import os
import re

filepath = 'lib/features/diet/data/models/active_diet_response_dto.dart'
with open(filepath, 'r') as f:
    content = f.read()

content = re.sub(
    r"factory ActiveDietResponseDto\.fromJson\(Map<String, dynamic> json\) \{.*?return _\$ActiveDietResponseDtoFromJson\(json\);.*?\} catch \(e\) \{.*?\}\n  \}",
    """factory ActiveDietResponseDto.fromJson(Map<String, dynamic> json) => _$ActiveDietResponseDtoFromJson(json);

  static ActiveDietResponseDto fromCustomJson(Map<String, dynamic> json) {
    try {
      return ActiveDietResponseDto.fromJson(json);
    } catch (e) {
      throw "Format Exception: unable to format start date or end date: $e";
    }
  }""",
    content,
    flags=re.DOTALL
)

content = content.replace("ActiveDietResponseDto.fromJson(d as Map<String, dynamic>)", "ActiveDietResponseDto.fromCustomJson(d as Map<String, dynamic>)")

with open(filepath, 'w') as f:
    f.write(content)

