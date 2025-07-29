import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';

InputDecoration searchInputDecoration({
  required String hintText,
  Widget? suffixIcon,
}) => InputDecoration(
  hintText: hintText,
  hintStyle: AppText.bodyBase.copyWith(color: Color(0xff9CA3AF)),
  prefixIcon: SvgPicture.asset('assets/svgs/search.svg', fit: BoxFit.scaleDown),
  suffixIcon: suffixIcon,
  constraints: BoxConstraints(maxHeight: 40),
  focusedBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(30),
    borderSide: BorderSide(color: AppColors.primaryColor, width: 1),
  ),
  contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 7),
  border: OutlineInputBorder(
    borderRadius: BorderRadius.circular(30),
    borderSide: BorderSide(color: Color(0xffD1D5DB), width: 1),
  ),
);
