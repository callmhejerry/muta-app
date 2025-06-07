import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';

class MealPlanWidget extends StatelessWidget {
  const MealPlanWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraint) {
        final maxWidth = MediaQuery.sizeOf(context).width;
        final width = maxWidth - 40;

        return Container(
          padding: EdgeInsets.all(18),
          height: 226,
          width: width,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(7),
            border: Border.all(color: Color(0xff9CA3AF)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                spacing: 10,
                children: [
                  SvgPicture.asset(
                    'assets/svgs/breakfast.svg',
                    colorFilter: ColorFilter.mode(
                      Color(0xff062549),
                      BlendMode.srcIn,
                    ),
                  ),
                  Text(
                    'Breakfast',
                    style: AppText.tinyText.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Spacer(),
              Text(
                'Oats with banana, almond butter & chia seeds',
                style: AppText.bodyBase.copyWith(height: 1.4),
              ),
              Spacer(),
              Text(
                '25g carbs · 10g protein · 15g fat · 350 kcal',
                style: AppText.tinyText.copyWith(color: AppColors.neutrals),
              ),
              Spacer(),
              Row(
                spacing: 13,
                children: [
                  Flexible(
                    child: Container(
                      height: 21,
                      alignment: Alignment.center,
                      padding: EdgeInsets.symmetric(horizontal: 8),
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.neutrals),
                        borderRadius: BorderRadius.circular(40),
                      ),
                      child: FittedBox(
                        child: Text(
                          'Recommended Time: 8:00 AM',
                          style: AppText.tinyText.copyWith(
                            fontSize: 10,
                            color: AppColors.neutrals,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Container(
                    height: 21,
                    alignment: Alignment.center,
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.neutrals),
                      borderRadius: BorderRadius.circular(40),
                    ),
                    child: FittedBox(
                      child: Text(
                        'Missed By: 9:30 AM',
                        style: AppText.tinyText.copyWith(
                          fontSize: 10,
                          color: AppColors.neutrals,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Spacer(flex: 2),
              Container(
                height: 30,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(40),
                  border: Border.all(color: AppColors.primaryColor),
                ),
                child: Text(
                  'Mark as eaten',
                  style: AppText.tinyText.copyWith(
                    color: AppColors.primaryColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
