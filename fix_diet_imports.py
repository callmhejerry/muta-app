import os

filepath = 'lib/features/diet/data/models/diet_response_dto.dart'
with open(filepath, 'r') as f:
    content = f.read()

content = content.replace("import 'package:muta_app/features/diet/domain/entities/meal_entity.dart';", "import 'package:muta_app/features/diet/domain/entities/daily_meal_breakdown_entity.dart';")

# Also fix daily_meal_breakdown.dart to daily_meal_breakdown_entity.dart
content = content.replace("import 'package:muta_app/features/diet/domain/entities/daily_meal_breakdown.dart';", "")

with open(filepath, 'w') as f:
    f.write(content)

