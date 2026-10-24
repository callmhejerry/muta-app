import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/user_app/features/analysis/bloc/analysis_screen_bloc/analysis_screen_bloc_state.dart';
import 'package:muta_app/user_app/features/analysis/entities/sleep_log_entity.dart';
import 'package:muta_app/user_app/features/analysis/presentation/widgets/sleep_bar_chart_widget.dart';

class QuickStatCard extends StatelessWidget {
  final BMIData? bmiData;
  final List<SleepLogEntity>? sleepLogs;

  const QuickStatCard({
    super.key,
    required this.bmiData,
    required this.sleepLogs,
  });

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
          if (bmiData != null)
            Expanded(
              flex: 132,
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 12, horizontal: 14),
                decoration: BoxDecoration(
                  color: AppColors.primaryColor10,
                  borderRadius: BorderRadius.circular(7),
                ),
                child: Column(
                  children: [
                    FittedBox(
                      child: Text(
                        'Current Weight',
                        style: AppText.tinyText.copyWith(
                          fontWeight: FontWeight.w600,
                          height: 1.4,
                        ),
                      ),
                    ),
                    Gap(5),
                    Text(
                      "${bmiData!.currentWeight ?? "0"} kg",
                      style: AppText.bodyLarge,
                    ),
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
                      "- ${bmiData!.weightGoalLoss} kg",
                      style: AppText.bodyLarge.copyWith(color: AppColors.error),
                    ),
                  ],
                ),
              ),
            ),
          Gap(13),
          Expanded(
            flex: 199,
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
                  if (sleepLogs != null)
                    Expanded(
                      child: SleepBarChart(
                        aspectRatio: 199 - 30 / 70,
                        sleepData: sleepLogs!,
                        barWidth: 15,
                        reseveredSize: 16,
                        space: 4,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
