import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/features/workout_plans/entities/workout_plan_entity.dart';
import 'package:muta_app/features/workout_plans/presentation/screen/workout_details_screen.dart';

class WorkoutPlanCard extends StatelessWidget {
  final WorkoutPlanEntity workoutPlanEntity;
  const WorkoutPlanCard({super.key, required this.workoutPlanEntity});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.pushNamed(WorkoutDetailsScreen.name, extra: workoutPlanEntity);
      },
      child: Container(
        width: 280,
        clipBehavior: Clip.antiAlias,
        height: 151,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(7)),
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.asset(
                'assets/images/yoga-woman.jpg',
                fit: BoxFit.cover,
              ),
            ),
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color(0xff353535),
                      Color(0xff4b4b4b).withValues(alpha: 0),
                    ],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.tertiaryColor,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(7),
                          bottomRight: Radius.circular(7),
                        ),
                      ),
                      child: Text(
                        'Weight Loss',
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Gap(4),
                          Text(
                            "15 Min HIIT for Beginners",
                            style: AppText.bodyLarge.copyWith(
                              color: Colors.white,
                            ),
                          ),
                          Gap(16),
                          Row(
                            spacing: 20,
                            children: [
                              Expanded(
                                child: Column(
                                  spacing: 20,
                                  children: [
                                    Row(
                                      spacing: 10,
                                      children: [
                                        Container(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 8,
                                            vertical: 4,
                                          ),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              7,
                                            ),
                                            color: Colors.white.withValues(
                                              alpha: .8,
                                            ),
                                          ),
                                          child: Row(
                                            spacing: 4,
                                            children: [
                                              SvgPicture.asset(
                                                'assets/svgs/fire.svg',
                                              ),
                                              Text(
                                                '500 Kcal',
                                                style: AppText.tinyText
                                                    .copyWith(
                                                      fontWeight:
                                                          FontWeight.w400,
                                                    ),
                                              ),
                                            ],
                                          ),
                                        ),

                                        Container(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 8,
                                            vertical: 4,
                                          ),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              7,
                                            ),
                                            color: Colors.white.withValues(
                                              alpha: .8,
                                            ),
                                          ),
                                          child: Row(
                                            spacing: 4,
                                            children: [
                                              SvgPicture.asset(
                                                'assets/svgs/stopwatch.svg',
                                              ),
                                              Text(
                                                '15 Min',
                                                style: AppText.tinyText
                                                    .copyWith(
                                                      fontWeight:
                                                          FontWeight.w400,
                                                    ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),

                                    Row(
                                      spacing: 10,
                                      children: [
                                        Row(
                                          spacing: 4,
                                          children: [
                                            SvgPicture.asset(
                                              'assets/svgs/users.svg',
                                            ),
                                            Text(
                                              '2.5M users',
                                              style: AppText.tinyText.copyWith(
                                                color: Colors.white,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                          ],
                                        ),
                                        Row(
                                          spacing: 4,
                                          children: [
                                            Icon(
                                              Icons.star_rounded,
                                              color: Colors.white,
                                              size: 18,
                                            ),
                                            Text(
                                              '994K rated',
                                              style: AppText.tinyText.copyWith(
                                                color: Colors.white,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                height: 36,
                                width: 36,
                                decoration: BoxDecoration(
                                  color: AppColors.primaryColor,
                                  shape: BoxShape.circle,
                                ),
                                child: Center(
                                  child: Icon(
                                    Icons.play_arrow,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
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
