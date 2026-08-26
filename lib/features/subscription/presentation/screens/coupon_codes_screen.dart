import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';

import '../../../../core/theme/app_colors.dart';

class CouponCodesScreen extends StatelessWidget {
  static const name = "coupon-code-screen";
  static const path = "coupon-code";

  const CouponCodesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Coupon Codes")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              padding: .all(24),
              decoration: BoxDecoration(
                borderRadius: .circular(10),
                border: .all(color: Color(0xffD1D5DB)),
                gradient: LinearGradient(
                  begin: .topLeft,
                  end: .bottomRight,
                  colors: [
                    Colors.white,
                    Color(0xffFFE1D7).withValues(alpha: .5),
                    Colors.white,
                  ],
                ),
              ),
              child: Column(
                children: [
                  Column(
                    spacing: 10,
                    crossAxisAlignment: .start,
                    children: [
                      Row(
                        mainAxisAlignment: .spaceBetween,
                        children: [
                          Text("FIT50", style: AppText.bodyLarge),
                          Row(
                            spacing: 10,
                            children: [
                              Icon(
                                Icons.circle,
                                color: Color(0xff9CA3AF),
                                size: 12,
                              ),
                              Text(
                                "Unused",
                                style: AppText.smallText.copyWith(
                                  fontWeight: .bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Container(
                        padding: .symmetric(horizontal: 16, vertical: 3),
                        decoration: BoxDecoration(
                          color: Color(0xffFFF0EB),
                          borderRadius: .circular(50),
                          border: .all(color: AppColors.accent),
                        ),
                        child: Row(
                          spacing: 5,
                          mainAxisSize: .min,
                          children: [
                            Icon(
                              Icons.star_rounded,
                              color: AppColors.accent,
                              size: 18,
                            ),
                            Text("Premium Plan", style: AppText.smallText),
                          ],
                        ),
                      ),
                      Gap(16),
                      Text(
                        "Expires in 30 days",
                        style: AppText.bodyBase.copyWith(
                          color: Color(0xff4B5563),
                        ),
                      ),
                      Gap(20),
                      AppSecondaryButton(
                        onTap: () {},
                        color: AppColors.accent,
                        child: Text(
                          "Apply Coupon",
                          style: AppText.buttonText.copyWith(
                            color: AppColors.accent,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
