
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/features/analysis/presentation/widgets/bmi_info_widget.dart';
import 'package:muta_app/features/analysis/presentation/widgets/completed_plan_info_widget.dart';
import 'package:muta_app/features/analysis/presentation/widgets/water_intake_info_widget.dart';

class AnalysisScreen extends StatelessWidget {
  static const name = 'analysis';
  static const path = '/analysis';
  const AnalysisScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Analysis'),
        actions: [IconButton(onPressed: () {}, icon: Icon(Icons.more_horiz))],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'Body Mass Index (BMI)',
                  style: AppText.smallText.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Tooltip(
                  triggerMode: TooltipTriggerMode.tap,
                  margin: EdgeInsets.symmetric(horizontal: 50),
                  verticalOffset: 30,
                  preferBelow: true,
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  waitDuration: Duration(milliseconds: 3500),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(7),
                    boxShadow: [
                      BoxShadow(
                        color: Color(0xff777777).withValues(alpha: .25),
                        blurRadius: 4,
                        spreadRadius: 0,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  textStyle: AppText.tinyText.copyWith(
                    color: Color(0xff4b5563),
                    fontFamily: 'AlbertSans',
                  ),

                  message:
                      'Body mass index (BMI) is a measure of body fat based on height and weight that applies to adult men and women.',
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Icon(
                      Icons.info_outline,
                      color: Color(0xff777777),
                      size: 18,
                    ),
                  ),
                ),
              ],
            ),
            Gap(8),
            BmiInfoWidget(),
            Gap(26),
            Text(
              'Sleep',
              style: AppText.smallText.copyWith(fontWeight: FontWeight.w600),
            ),
            Gap(8),
            Container(
              width: double.infinity,
              height: 259,
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.tertiaryColor30),
                color: Color(0xffEAECF5),
                borderRadius: BorderRadius.circular(7),
              ),
            ),
            Gap(26),
            Text(
              'Daily Water Intake',
              style: AppText.smallText.copyWith(fontWeight: FontWeight.w600),
            ),
            Gap(8),
            WaterIntakeInfoWidget(),
            Gap(26),
            Text(
              'Plans Completed',
              style: AppText.smallText.copyWith(fontWeight: FontWeight.w600),
            ),
            Gap(8),
            CompletedPlanInfoWidget(),
            Gap(26),
          ],
        ),
      ),
    );
  }
}
