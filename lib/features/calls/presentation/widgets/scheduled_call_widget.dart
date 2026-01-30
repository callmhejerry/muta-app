import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text.dart';
import '../../../../core/widgets/app_button.dart';

class ScheduleCallWidget extends StatelessWidget {
  const ScheduleCallWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: .infinity,
      padding: .symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: .circular(7),
        color: Color(0xffF5FAFF),
        border: Border.all(color: AppColors.primaryColor30),
      ),
      child: Column(
        spacing: 16,
        crossAxisAlignment: .start,
        children: [
          Row(
            crossAxisAlignment: .start,
            spacing: 14,
            children: [
              CircleAvatar(),
              Expanded(
                child: Column(
                  spacing: 2,
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      "Invitation to Call",
                      style: AppText.bodyBase.copyWith(
                        fontSize: 15,
                        height: 1.6,
                      ),
                    ),
                    Text(
                      'Today, 1:00 - 1:30 PM, by Coach Jimmy',
                      style: AppText.tinyText.copyWith(height: 1.6),
                    ),
                    Text(
                      "Video Call",
                      style: AppText.tinyText.copyWith(height: 1.6),
                    ),
                  ],
                ),
              ),
            ],
          ),
          AppSecondaryButton(
            onTap: () {},
            height: 35,
            color: AppColors.primaryColor,
            child: Text(
              "Join",
              style: AppText.smallText.copyWith(
                color: AppColors.primaryColor,
                fontWeight: .bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
