import 'package:flutter/material.dart';

abstract class AppColors {
  static const primaryColor = Color(0xff147DF5);
  static const secondaryColor = Color(0xff06DC45);
  static const tertiaryColor = Color(0xff00128C);
  static const brandBlack = Color(0xff10121F);
  static const brandWhite = Color(0xffF9FFFC);
  static const error = Color(0xffFF5252);

  static final gradient = LinearGradient(
    colors: [primaryColor, Color(0xff0C498F)],
  );
}
