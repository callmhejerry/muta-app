import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/datetime_extention.dart';
import 'package:muta_app/user_app/features/home/domain/entities/daily_challenge.dart';

class DailyChallengeBigCard extends StatelessWidget {
  final DailyChallengeEntity dailyChallengeEntity;
  const DailyChallengeBigCard({super.key, required this.dailyChallengeEntity});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 155,
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.secondaryColor40),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          stops: [0.0, 0.1, 0.5, 0.9, 1],
          colors: [
            Colors.white.withValues(alpha: .85),
            AppColors.secondaryColor30,
            AppColors.secondaryColor30,
            AppColors.secondaryColor30,
            Colors.white.withValues(alpha: .85),
          ],
        ),
        borderRadius: BorderRadius.circular(7),

        color: AppColors.secondaryColor30,
      ),
      child: Stack(
        children: [
          Positioned(
            top: -3,
            left: 0,
            right: 0,
            child: Opacity(
              opacity: .10,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(8, (index) {
                  if (index.isEven) {
                    return SvgPicture.asset(
                      'assets/svgs/sun.svg',
                      height: 28.5,
                      width: 28.5,
                    );
                  }
                  return SvgPicture.asset(
                    'assets/svgs/dum-bell.svg',
                    height: 28.5,
                    width: 28.5,
                  );
                }),
              ),
            ),
          ),
          Positioned(
            bottom: -3,
            left: 0,
            right: 0,
            child: Opacity(
              opacity: .10,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(7, (index) {
                  if (index.isEven) {
                    return SvgPicture.asset(
                      'assets/svgs/sun.svg',
                      height: 28.5,
                      width: 28.5,
                    );
                  }
                  return SvgPicture.asset(
                    'assets/svgs/dum-bell.svg',
                    height: 28.5,
                    width: 28.5,
                  );
                }),
              ),
            ),
          ),
          Positioned(
            left: 25,
            right: 25,
            top: 0,
            bottom: 0,
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SvgPicture.asset(
                        'assets/svgs/daily-challenge.svg',
                        height: 32.5,
                        width: 32.5,
                      ),
                      Gap(16),
                      Text(
                        'Daily Challenge',
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                          color: Color(0xff024215),
                        ),
                      ),
                      Gap(8),
                      Text(
                        dailyChallengeEntity.date.formatDateWithTodayLabel(),
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Color(0xff024215),
                        ),
                      ),
                    ],
                  ),
                ),
                Gap(20),
                Column(
                  spacing: 4,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'Streak',
                      style: AppText.tinyText.copyWith(
                        color: Color(0xff024215),
                      ),
                    ),
                    Row(
                      spacing: 8,
                      children: [
                        SvgPicture.asset(
                          'assets/svgs/notification-flash.svg',
                          height: 24,
                          width: 15,
                          colorFilter: ColorFilter.mode(
                            Color(0xff024215),
                            BlendMode.srcIn,
                          ),
                        ),
                        Text(
                          dailyChallengeEntity.streak.toString(),
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Color(0xff024215),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
