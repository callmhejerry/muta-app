import 'package:flutter/material.dart';

abstract class AppColors {
  static const primaryColor = Color(0xff147DF5);
  static const secondaryColor = Color(0xff06DC45);
  static const secondaryColor30 = Color(0xffB4F5C7);
  static const accent30 = Color(0xffFFD3C2);
  static const accentColor = Color(0xffFFCB35);
  static const tertiaryColor = Color(0xff00128C);
  static const tertiaryColor30 = Color(0xffB3B8DD);
  static const brandBlack = Color(0xff10121F);
  static const brandWhite = Color(0xffF9FFFC);
  static const error = Color(0xffFF5252);

  static final gradient = LinearGradient(
    colors: [primaryColor, Color(0xff0C498F)],
  );
}
