import 'package:flutter/material.dart';
import 'package:muta_app/core/theme/app_text.dart';

class FitnessInfoTextField extends StatelessWidget {
  final TextEditingController controller;
  final String title;
  final String hintText;
  const FitnessInfoTextField({
    super.key,
    required this.controller,
    required this.hintText,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 20),
      height: 61,
      decoration: BoxDecoration(
        color: Color(0xffE7F2FE),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Text(
            title,
            style: AppText.bodyBase.copyWith(color: Color(0xff4B5563)),
          ),
          Expanded(
            child: TextField(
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
    );
  }
}
