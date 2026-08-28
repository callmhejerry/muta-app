import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/coach_app/home/presentation/routes/coach_home_routes.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/user_app/features/home/domain/entities/health_nugget_entity.dart';
import 'package:muta_app/user_app/features/home/presentation/route/home_route.dart';

class HealthNuggetCard extends StatelessWidget {
  final HealthNuggetEntity healthNuggetEntity;
  const HealthNuggetCard({super.key, required this.healthNuggetEntity});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if (AppConfig.userType == .coach) {
          CoachHealthNuggetScreenRoute().push(context);
        } else {
          UserHealthNuggetScreenRoute().push(context);
        }
      },
      child: Container(
        width: double.infinity,
        clipBehavior: Clip.antiAlias,
        margin: EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(7),
          gradient: RadialGradient(
            colors: [Color(0xff147df5), Color(0xff419aff)],
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              bottom: 0,
              right: 0,
              left: 0,
              child: SvgPicture.asset(
                'assets/svgs/muta-fit-wave.svg',
                fit: BoxFit.cover,
              ),
            ),
            Positioned(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 13),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Gap(17),
                    Text(
                      'HEALTH NUGGET',
                      style: TextStyle(
                        fontSize: 11,
                        color: Color(0xffD0DCD9),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Gap(9),
                    Text(
                      healthNuggetEntity.healthNugget,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                    Gap(14),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(75),
                        ),
                        padding: EdgeInsets.symmetric(
                          vertical: 7,
                          horizontal: 31,
                        ),
                        child: Text(
                          'View',
                          style: TextStyle(
                            color: AppColors.primaryColor,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    Gap(11.45),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
