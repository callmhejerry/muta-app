import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/user_app/features/analysis/bloc/analysis_screen_bloc/analysis_screen_bloc.dart';
import 'package:muta_app/user_app/features/analysis/entities/sleep_log_entity.dart';
import 'package:muta_app/user_app/features/analysis/presentation/widgets/sleep_bar_chart_widget.dart';
import 'package:muta_app/user_app/features/analysis/presentation/widgets/update_sleep_bottom_sheet.dart';
import 'package:muta_app/user_app/route/user_app_route.dart';

class SleepHoursInfoWidget extends StatelessWidget {
  final List<SleepLogEntity> sleepLogs;
  final bool canChangeSleepLog;
  const SleepHoursInfoWidget({
    super.key,
    required this.sleepLogs,
    this.canChangeSleepLog = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 259,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.tertiaryColor30),
        color: Color(0xffEAECF5),
        borderRadius: BorderRadius.circular(7),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            spacing: 8,
            children: [
              SvgPicture.asset('assets/svgs/sleep.svg'),
              Text(
                "Sleep (Last 7 Days)",
                style: AppText.smallText.copyWith(fontWeight: FontWeight.w600),
              ),
            ],
          ),
          Gap(23),
          Expanded(
            child: SleepBarChart(
              sleepData: sleepLogs,
              aspectRatio: 350 - 40 / 128,
            ),
          ),
          if (canChangeSleepLog) ...[
            Gap(5),
            AppSecondaryButton(
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  useRootNavigator: true,
                  useSafeArea: true,
                  backgroundColor: Colors.white,

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(45),
                      topRight: Radius.circular(45),
                    ),
                  ),
                  builder: (_) {
                    return BlocProvider<AnalysisScreenBloc>.value(
                      value: context.read<AnalysisScreenBloc>(),
                      child: UpdateSleepBottomSheet(),
                    );
                  },
                );
              },
              color: AppColors.tertiaryColor,
              height: 34,
              child: Text(
                'Update Sleep for Last Night',
                style: AppText.smallText.copyWith(
                  color: AppColors.tertiaryColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
