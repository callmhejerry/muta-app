import 'package:flutter/material.dart';
import 'package:muta_app/core/theme/app_colors.dart';

abstract class AppText {
  static final h1 = TextStyle(
    fontSize: 48,
    fontWeight: FontWeight.w700,
    height: 1.2,
    color: AppColors.brandBlack,
    letterSpacing: 0,
  );

  static final h2 = TextStyle(
    fontSize: 36,
    fontWeight: FontWeight.w600,
    height: 1.3,
    letterSpacing: 0,
    color: AppColors.brandBlack,
  );

  static final h3 = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.w600,
    height: 1.4,
    color: AppColors.brandBlack,
    letterSpacing: 0,
  );
  static final h4 = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w600,
    height: 1.5,
    letterSpacing: 0,
    color: AppColors.brandBlack,
  );

  static final buttonText = TextStyle(
    color: AppColors.brandWhite,
    fontSize: 18,
    fontWeight: FontWeight.bold,
    height: 1.5,
  );
  static final secButtonText = TextStyle(
    color: AppColors.primaryColor,
    fontSize: 18,
    fontWeight: FontWeight.bold,
    height: 1.5,
  );
  static final bodyLarge = TextStyle(
    fontSize: 18,
    color: AppColors.brandBlack,
    fontWeight: FontWeight.bold,
    height: 1.5,
    letterSpacing: 0,
  );
  static final bodyBase = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: AppColors.brandBlack,
    height: 1.6,
    letterSpacing: 0,
  );

  static final smallText = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.brandBlack,
    height: 1.5,
    letterSpacing: 0,
  );
  static final tinyText = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 1.5,
    color: AppColors.brandBlack,
    letterSpacing: 0,
  );
}
