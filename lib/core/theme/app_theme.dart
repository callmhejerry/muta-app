import 'package:flutter/material.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';

abstract class AppTheme {
  static final defaultTheme = ThemeData(
    fontFamily: 'AlbertSans',
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.white,
      centerTitle: false,
      titleTextStyle: AppText.bodyLarge,
    ),
    textButtonTheme: TextButtonThemeData(
      style: ButtonStyle(
        foregroundColor: WidgetStatePropertyAll(AppColors.primaryColor),
      ),
    ),
    scaffoldBackgroundColor: Colors.white,

    colorSchemeSeed: AppColors.primaryColor,
  );
}
