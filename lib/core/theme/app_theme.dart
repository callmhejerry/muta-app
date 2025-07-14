import 'package:flutter/material.dart';
import 'package:muta_app/core/theme/app_colors.dart';

abstract class AppTheme {
  static final defaultTheme = ThemeData(
    fontFamily: 'AlbertSans',
    appBarTheme: AppBarTheme(
      surfaceTintColor: Colors.white,
      backgroundColor: Colors.white,
      centerTitle: false,
      titleTextStyle: TextStyle(
        fontSize: 18,
        fontFamily: 'AlbertSans',
        color: AppColors.brandBlack,
        fontWeight: FontWeight.bold,
        height: 1.5,
        letterSpacing: 0,
      ),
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
