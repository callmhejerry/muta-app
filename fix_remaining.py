import os

# 1. Fix call_response_dto.g.dart
filepath = 'lib/features/calls/data/models/call_response_dto.dart'
with open(filepath, 'r') as f:
    content = f.read()
content = content.replace("part 'call_response_dto.g.dart';\n", "")
with open(filepath, 'w') as f:
    f.write(content)

# 2. Fix diet_response_dto.dart
filepath = 'lib/features/diet/data/models/diet_response_dto.dart'
with open(filepath, 'r') as f:
    content = f.read()
content = content.replace("import 'package:muta_app/core/utils/helper_functions.dart';", "import 'package:muta_app/core/utils/parse_time.dart';")
with open(filepath, 'w') as f:
    f.write(content)

# 3. Fix active_diet_response_dto.dart conflicting name
filepath = 'lib/features/diet/data/models/active_diet_response_dto.dart'
with open(filepath, 'r') as f:
    content = f.read()
content = content.replace("factory ActiveDietResponseDto.fromCustomJson(Map<String, dynamic> json) => _$ActiveDietResponseDtoFromJson(json);", "factory ActiveDietResponseDto.fromJson(Map<String, dynamic> json) => _$ActiveDietResponseDtoFromJson(json);")
with open(filepath, 'w') as f:
    f.write(content)

