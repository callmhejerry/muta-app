import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/features/workout_plans/presentation/screen/workout_details_screen.dart';

class CurrentPlanCard extends StatelessWidget {
  const CurrentPlanCard({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.pushNamed(WorkoutDetailsScreen.name);
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(7),
        child: SizedBox(
          height: 106,
          width: double.infinity,
          child: Stack(
            children: [
              Positioned(
                left: 0,
                right: 0,
                top: 0,
                bottom: 0,
                child: Image.asset(
                  'assets/images/dead-lift.jpg',
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                    color: Colors.black.withValues(alpha: .6),
                    child: Column(
                      children: [
                        Row(
                          spacing: 20,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                spacing: 3,
                                children: [
                                  Text(
                                    'Lower Body Training',
                                    style: AppText.bodyLarge.copyWith(
                                      color: AppColors.brandWhite,
                                      fontSize: 16,
                                    ),
                                  ),
                                  Row(
                                    spacing: 4,
                                    children: [
                                      Icon(
                                        Icons.play_circle_outline_rounded,
                                        color: AppColors.brandWhite,
                                      ),
                                      Text(
                                        '5 rounds completed (5/12)',
                                        style: AppText.smallText.copyWith(
                                          color: AppColors.brandWhite,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            Icon(
                              Icons.arrow_forward,
                              color: AppColors.brandWhite,
                            ),
                          ],
                        ),
                        Gap(18),
                        LinearProgressIndicator(
                          value: .5,
                          color: Colors.white,
                          minHeight: 4,
                          borderRadius: BorderRadius.circular(50),
                          backgroundColor: Color(0xff6A6866),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
