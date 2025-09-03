import 'dart:math';

import 'package:flutter/material.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/utils/get_bmi_pointer_position.dart';

class MultiColoredBMIGraph extends StatelessWidget {
  final double bmi;
  const MultiColoredBMIGraph({super.key, required this.bmi});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: min(261, MediaQuery.sizeOf(context).width * (261 / 390)),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(50),
            child: SizedBox(
              height: 10,
              width: min(261, MediaQuery.sizeOf(context).width * (261 / 390)),
              child: Row(
                children: [
                  Expanded(child: Container(color: Color(0xffFFA726))),
                  Expanded(child: Container(color: Color(0xff00B08B))),
                  Expanded(child: Container(color: Color(0xffFF5252))),
                  Expanded(child: Container(color: Color(0xffB23939))),
                ],
              ),
            ),
          ),
          Positioned(
            top: -5,
            bottom: -5,
            left:
                getBMIPointerPosition(bmi).position *
                min(261, MediaQuery.sizeOf(context).width * (261 / 390)),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(width: 2, height: 10, color: AppColors.brandWhite),
                Container(
                  height: 20,
                  width: 2,
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
                Container(width: 2, height: 10, color: AppColors.brandWhite),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
