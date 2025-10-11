import 'dart:ui';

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
}
