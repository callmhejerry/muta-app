import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/user_app/features/analysis/bloc/analysis_screen_bloc/analysis_screen_bloc.dart';
import 'package:muta_app/user_app/features/analysis/presentation/widgets/update_water_intake_bottom_sheet.dart';

class WaterIntakeInfoWidget extends StatelessWidget {
  final double? waterIntake;
  final bool canChangeWaterIntake;
  const WaterIntakeInfoWidget({
    super.key,
    required this.waterIntake,
    this.canChangeWaterIntake = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 17, horizontal: 20),

      decoration: BoxDecoration(
        color: Color(0xffF0F7FF),
        borderRadius: BorderRadius.circular(7),
        border: Border.all(color: Color(0xffB9D8FC)),
      ),
      child: Column(
        children: [
          Row(
            spacing: 8,
            children: [
              SvgPicture.asset('assets/svgs/cup.svg'),
              Text(
                'Today ${DateFormat('EEE d, MMM').format(DateTime.now())}',
                style: AppText.smallText.copyWith(fontWeight: FontWeight.w600),
              ),
            ],
          ),
          Gap(25),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Your water intake (${waterIntake ?? 0} ltrs)',
                style: AppText.tinyText.copyWith(
                  fontWeight: FontWeight.w500,
                  color: AppColors.neutrals,
                ),
              ),
              Text(
                'Recommended',
                style: AppText.tinyText.copyWith(
                  fontWeight: FontWeight.w500,
                  color: AppColors.neutrals,
                ),
              ),
            ],
          ),
          Gap(7),
          ClipRRect(
            borderRadius: BorderRadius.circular(50),
            child: TweenAnimationBuilder(
              duration: Duration(seconds: 3),
              curve: Curves.easeInOut,
              tween: Tween<double>(begin: 0, end: waterIntake ?? 0),
              builder: (context, value, child) {
                return LinearProgressIndicator(
                  minHeight: 33,
                  value: value > 0 ? (value / 10) + 0.1 : value,
                  color: AppColors.primaryColor,
                  backgroundColor: Color(0xffB9D8FC),
                );
              },
            ),
          ),
          Gap(7),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(9, (index) {
              return Text('${index}L');
            }),
          ),
          if (canChangeWaterIntake) ...[
            Gap(37),
            InkWell(
              borderRadius: BorderRadius.circular(36),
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
                      value: context.read(),
                      child: UpdateWaterIntakeBottomSheet(),
                    );
                  },
                );
              },
              child: Container(
                height: 34,
                width: 302,
                decoration: BoxDecoration(
                  border: Border.all(width: 1.4, color: AppColors.primaryColor),
                  borderRadius: BorderRadius.circular(36),
                ),
                child: Center(
                  child: Text(
                    'Update Water Intake',
                    style: AppText.smallText.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryColor,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
