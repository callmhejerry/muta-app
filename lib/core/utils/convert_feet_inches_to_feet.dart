double feetInchesToFeet(String height) {
  final parts = height.split("'");
  final feet = double.tryParse(parts[0]) ?? 0;
  final inches = parts.length > 1
      ? double.tryParse(parts[1].replaceAll('"', '')) ?? 0
      : 0;
  return feet + (inches / 12);
}

double feetToMeters(double feet) {
  return feet * 0.3048;
}

String? feetToFeetInches(num? valueInFeet) {
  if (valueInFeet == null) return null;

  // Separate feet (integer part)
  int feet = valueInFeet.floor();

  // Get the remaining fractional feet
  double fractionalFeet = (valueInFeet - feet).toDouble();

  // Convert fractional feet to inches
  int inches = (fractionalFeet * 12).round();

  // Handle cases where inches round up to 12
  if (inches == 12) {
    feet += 1;
    inches = 0;
  }

  return "$feet'$inches";
}
