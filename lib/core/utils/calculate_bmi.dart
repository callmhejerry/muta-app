String? calculateBMI(String? heightStr, String? weightStr) {
  if (heightStr == null || weightStr == null) {
    return null;
  }

  // Parse weight
  final weight = double.tryParse(weightStr);
  if (weight == null) throw FormatException("Invalid weight format");

  // Parse height
  // Example: "5'9"
  final regex = RegExp(r"(\d+)'(\d+)");
  final match = regex.firstMatch(heightStr);
  if (match == null) throw FormatException("Invalid height format");

  final feet = int.parse(match.group(1)!);
  final inches = int.parse(match.group(2)!);

  // Convert to meters
  final heightInMeters = (feet * 0.3048) + (inches * 0.0254);

  // Calculate BMI
  final bmi = weight / (heightInMeters * heightInMeters);
  return double.parse(
    bmi.toStringAsFixed(1),
  ).toString(); // Round to 1 decimal place
}
