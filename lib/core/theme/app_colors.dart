import 'package:flutter/material.dart';

abstract class AppColors {
  static const primaryColor = Color(0xff147DF5);
  static const primaryColor30 = Color(0xffB9D8FC);
  static const primaryColor40 = Color(0xffA1CBFB);
  static const primaryColor10 = Color(0xffE7F2FE);
  static const secondaryColor = Color(0xff06DC45);
  static const secondaryColor30 = Color(0xffB4F5C7);
  static const secondaryColor40 = Color(0xff9BF1B5);
  static const accent30 = Color(0xffFFD3C2);
  static const accentColor = Color(0xffFFCB35);
  static const tertiaryColor = Color(0xff00128C);
  static const tertiaryColor30 = Color(0xffB3B8DD);
  static const brandBlack = Color(0xff10121F);
  static const brandWhite = Color(0xffF9FFFC);
  static const error = Color(0xffFF5252);

  static const accent = Color(0xffFF6B35);
  static const neutrals = Color(0xff4B5563);

  static final gradient = LinearGradient(
    colors: [primaryColor, Color(0xff0C498F)],
  );
}
