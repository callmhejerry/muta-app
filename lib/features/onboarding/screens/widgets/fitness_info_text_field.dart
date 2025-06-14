import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';

class FitnessInfoTextField extends StatelessWidget {
  final TextEditingController controller;
  final String? title;
  final String hintText;
  final bool isOptional;
  final List<TextInputFormatter>? inputFormatters;
  const FitnessInfoTextField({
    super.key,
    required this.controller,
    required this.hintText,
    required this.title,
    required this.isOptional,
    this.inputFormatters,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          alignment: Alignment.center,
          padding: EdgeInsets.symmetric(horizontal: 20),
          height: 61,
          decoration: BoxDecoration(
            color: Color(0xffE7F2FE),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            spacing: 20,
            children: [
              if (title != null)
                Text(
                  title!,
                  style: AppText.bodyBase.copyWith(color: Color(0xff4B5563)),
                ),
              Expanded(
                child: TextField(
                  inputFormatters: inputFormatters,
                  controller: controller,
                  textAlign: TextAlign.right,
                  style: AppText.bodyLarge.copyWith(color: Colors.black),
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: hintText,
                    hintTextDirection: TextDirection.rtl,
                    hintStyle: AppText.bodyLarge.copyWith(
                      color: Colors.black.withValues(alpha: .16),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        if (isOptional)
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 2),
            decoration: BoxDecoration(
              color: Color(0xffD1D5DB),
              borderRadius: BorderRadius.only(
                bottomRight: Radius.circular(7),
                topLeft: Radius.circular(7),
              ),
            ),
            child: Text(
              'Optional',
              style: TextStyle(
                fontSize: 10,
                color: AppColors.brandBlack,
                fontFamily: 'Inter',
              ),
            ),
          ),
      ],
    );
  }
}
