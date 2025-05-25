import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';

class QuickStatCard extends StatelessWidget {
  const QuickStatCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(13),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(7),
        color: Colors.white,
        border: Border.all(color: Color(0xffE9E9E9)),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.symmetric(vertical: 12, horizontal: 14),
            decoration: BoxDecoration(
              color: AppColors.primaryColor10,
              borderRadius: BorderRadius.circular(7),
            ),
            child: Column(
              children: [
                Text(
                  'Current Weight',
                  style: AppText.tinyText.copyWith(
                    fontWeight: FontWeight.w600,
                    height: 1.4,
                  ),
                ),
                Gap(5),
                Text("75 kg", style: AppText.bodyLarge),
                Gap(10),
                Text(
                  "Weight loss",
                  style: AppText.tinyText.copyWith(
                    fontWeight: FontWeight.w600,
                    height: 1.4,
                  ),
                ),
                Gap(5),
                Text(
                  "- 5 kg",
                  style: AppText.bodyLarge.copyWith(color: AppColors.error),
                ),
              ],
            ),
          ),
          Gap(13),
          Expanded(
            child: Container(
              height: 128,
              padding: EdgeInsets.symmetric(horizontal: 15, vertical: 12),
              decoration: BoxDecoration(
                color: Color(0xffEAECF5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                spacing: 13,
                children: [
                  Row(
                    spacing: 8,
                    children: [
                      SvgPicture.asset('assets/svgs/night.svg'),
                      Text(
                        'Sleep',
                        style: AppText.smallText.copyWith(
                          fontWeight: FontWeight.w600,
                          color: Color(0xff192126),
                        ),
                      ),
                    ],
                  ),
                  Expanded(child: SizedBox()),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
