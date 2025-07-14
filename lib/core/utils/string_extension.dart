import 'dart:ui';

extension StringExtension on String {
  Color toColor() {
    String hex = replaceAll('#', '');

    // Support shorthand like "FFF" => "FFFFFF"
    if (hex.length == 3) {
      hex = hex.split('').map((c) => c * 2).join();
    }

    // Add default opacity if not present
    if (hex.length == 6) {
      hex = 'FF$hex';
    }

    return Color(int.parse(hex, radix: 16));
  }
}
