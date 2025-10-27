import 'package:flutter/material.dart';

final Map<String, Color> colorNameMap = {
  'red': Colors.red,
  'blue': Colors.blue,
  'green': Colors.green,
  'yellow': Colors.yellow,
  'black': Colors.black,
  'white': Colors.white,
  'orange': Colors.orange,
  'pink': Colors.pink,
  'purple': Colors.purple,
  'grey': Colors.grey,
  // Add others as needed
};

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

  Color parseColor() {
    final key = trim().toLowerCase();
    return colorNameMap[key] ?? Colors.grey; // default/fallback color
  }

  String truncateFileName({int maxLength = 20}) {
    // Separate name and extension
    final dotIndex = lastIndexOf('.');
    if (dotIndex == -1 || dotIndex == 0) {
      // No extension or hidden file (e.g. .gitignore)
      return length > maxLength ? '${substring(0, maxLength - 3)}...' : this;
    }

    final name = substring(0, dotIndex);
    final ext = substring(dotIndex); // includes the dot

    // How many chars of the name we can keep
    final allowed = maxLength - ext.length - 3; // for "..."
    if (allowed <= 0) return '...$ext';

    return name.length > allowed
        ? '${name.substring(0, allowed)}...$ext'
        : this;
  }
}
