import 'package:muta_app/core/utils/convert_feet_inches_to_feet.dart';

String? calculateBMI(String? heightStr, String? weightStr) {
  if (heightStr == null || weightStr == null) {
    return null;
  }

  // Parse weight
  final weight = double.tryParse(weightStr);
  if (weight == null) throw FormatException("Invalid weight format");
  final height = double.tryParse(heightStr);

  if (height == null) throw FormatException('Invalid height format $height');

  // Convert to meters
  final heightInMeters = feetToMeters(height);

  // Calculate BMI
  final bmi = weight / (heightInMeters * heightInMeters);
  return double.parse(
    bmi.toStringAsFixed(1),
  ).toString(); // Round to 1 decimal place
}
