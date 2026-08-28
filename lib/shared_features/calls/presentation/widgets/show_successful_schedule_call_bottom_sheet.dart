import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/timeof_day_extension.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/shared_features/calls/bloc/call_bloc/call_bloc_state.dart';

class SuccessfulScheduleCallBottomSheet extends StatelessWidget {
  final DateTime callDate;
  final TimeOfDay startTime;
  final TimeOfDay endTime;
  final CallType callType;
  final String description;

  const SuccessfulScheduleCallBottomSheet({
    super.key,
    required this.callDate,
    required this.callType,
    required this.description,
    required this.endTime,
    required this.startTime,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Gap(42),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Visibility.maintain(visible: false, child: Icon(Icons.close)),
              Text('Call Scheduled', style: AppText.bodyLarge),
              InkWell(
                onTap: () {
                  context.pop();
                },
                child: Icon(Icons.close),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            children: [
              Gap(30),
              SvgPicture.asset('assets/svgs/big-check.svg'),
              Gap(33),
              Column(
                children: [
                  Text(
                    "Date: ${DateFormat("dd MMM, yyyy").format(callDate)}, ${startTime.formatTimeOfDay(context)} - ${endTime.formatTimeOfDay(context)}\n ${switch (callType) {
                      .audio => "Voice",
                      .video => "Video",
                      _ => "Voice",
                    }}\n Description: ${description.isEmpty ? "None" : description}",
                    maxLines: 3,
                    overflow: .ellipsis,
                    style: AppText.bodyBase.copyWith(
                      color: AppColors.neutrals,
                      height: 1.6,
                    ),
                    textAlign: .center,
                  ),
                ],
              ),
              Gap(31),
              AppPrimaryButton(
                onTap: () {
                  context.pop();
                },
                child: Text("Okay", style: AppText.buttonText),
              ),
              Gap(16),
              Gap(MediaQuery.paddingOf(context).bottom),
            ],
          ),
        ),
      ],
    );
  }
}
