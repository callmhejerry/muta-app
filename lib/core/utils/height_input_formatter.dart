import 'package:flutter/services.dart';

class SmartHeightInputFormatter extends TextInputFormatter {
  // static final _digitsOnly = RegExp(r'\d');

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final text = newValue.text;

    // Allow clearing
    if (text.isEmpty) return newValue;

    // Strip invalid characters
    final clean = text.replaceAll(RegExp(r"[^0-9']"), '');

    // Count apostrophes
    final apostropheCount = "'".allMatches(clean).length;
    if (apostropheCount > 1) return oldValue;

    // Auto-format if no apostrophe yet and more than 1 digit
    if (!clean.contains("'") && clean.length > 1) {
      final feet = clean.substring(0, 1);
      final inches = clean.substring(1);
      final formatted = "$feet'$inches";
      return TextEditingValue(
        text: formatted,
        selection: TextSelection.collapsed(offset: formatted.length),
      );
    }

    // Allow valid text like 6 or 6'1
    final validPattern = RegExp(r"^\d{1,2}('{1}\d{0,2})?$");
    if (validPattern.hasMatch(clean)) {
      return TextEditingValue(
        text: clean,
        selection: TextSelection.collapsed(offset: clean.length),
      );
    }

    return oldValue; // Reject invalid patterns
  }
}
