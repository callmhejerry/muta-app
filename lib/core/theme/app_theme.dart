import 'package:flutter/material.dart';
import 'package:muta_app/core/theme/app_colors.dart';

abstract class AppTheme {
  static final defaultTheme = ThemeData(
    fontFamily: 'AlbertSans',
    textButtonTheme: TextButtonThemeData(
      style: ButtonStyle(
        foregroundColor: WidgetStatePropertyAll(AppColors.primaryColor),
      ),
    ),
    scaffoldBackgroundColor: Colors.white,

    colorSchemeSeed: AppColors.primaryColor,
  );
}
