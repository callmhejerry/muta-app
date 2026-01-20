import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/core/widgets/app_text_field.dart';

class ScheduleCallScreen extends StatelessWidget {
  const ScheduleCallScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Schedule Call'),
        leading: IconButton(
          onPressed: () {
            context.pop();
          },
          icon: Icon(Icons.close),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Gap(16),
            Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                Text("Joel Mgbikeh’s call", style: AppText.bodyBase),
                Text(
                  "Go to Chat",
                  style: AppText.smallText.copyWith(
                    color: AppColors.primaryColor,
                  ),
                ),
              ],
            ),
            Gap(8),
            Container(
              padding: .symmetric(horizontal: 20, vertical: 17),
              decoration: BoxDecoration(
                color: Color(0xffF5FAFF),
                borderRadius: .circular(7),
                border: .all(color: Color(0xffB9D8FC)),
              ),
              child: Column(
                spacing: 24,
                crossAxisAlignment: .start,
                children: [
                  ScheduleCallTime(dateTime: DateTime.now(), title: "Start"),
                  ScheduleCallTime(dateTime: DateTime.now(), title: "End"),
                  Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      Text("Call Type"),
                      Row(
                        children: [
                          SvgPicture.asset(
                            'assets/svgs/video.svg',
                            colorFilter: .mode(AppColors.primaryColor, .srcIn),
                          ),
                          Gap(8),
                          Text("Video Call", style: AppText.bodyBase),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Gap(16),
            AppTextField(
              hintText: "Enter description (Optional)",
              minlines: 6,
              maxlines: 6,
            ),
            Spacer(),
            SafeArea(
              child: Column(
                spacing: 22,
                children: [
                  AppPrimaryButton(
                    onTap: () {},
                    child: Text("Schedule call", style: AppText.buttonText),
                  ),
                  AppSecondaryButton(
                    onTap: () {},
                    color: AppColors.error,
                    child: Text(
                      "Discard",
                      style: AppText.secButtonText.copyWith(
                        color: AppColors.error,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Gap(16),
          ],
        ),
      ),
    );
  }
}

class ScheduleCallTime extends StatelessWidget {
  final String title;
  final DateTime dateTime;

  const ScheduleCallTime({
    super.key,
    required this.title,
    required this.dateTime,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Row(
            spacing: 10,
            children: [
              Text(
                "$title:",
                style: AppText.bodyBase.copyWith(color: AppColors.neutrals),
              ),
              SvgPicture.asset(
                'assets/svgs/calendar.svg',
                colorFilter: .mode(AppColors.primaryColor, .srcIn),
              ),
              Text(
                DateFormat("dd MMM, yyyy").format(dateTime), //  "22 Jun, 2024",
                style: AppText.bodyBase.copyWith(color: AppColors.neutrals),
              ),
            ],
          ),
        ),
        Gap(30),
        Row(
          spacing: 10,
          children: [
            Icon(Icons.access_time, color: AppColors.primaryColor, size: 16),
            Text(
              DateFormat("hh:mm a").format(dateTime), //"1:00PM"
              style: AppText.bodyBase,
            ),
          ],
        ),
      ],
    );
  }
}
