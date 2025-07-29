double feetInchesToFeet(String height) {
  final parts = height.split("'");
  final feet = double.tryParse(parts[0]) ?? 0;
  final inches =
      parts.length > 1 ? double.tryParse(parts[1].replaceAll('"', '')) ?? 0 : 0;
  return feet + (inches / 12);
}
