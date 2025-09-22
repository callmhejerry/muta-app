import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';

class CurrentPlanCard extends StatelessWidget {
  final VoidCallback onTap;
  final String title;
  final String subTitle;
  final String? image;
  final double? progress;
  const CurrentPlanCard({
    super.key,
    required this.onTap,
    required this.subTitle,
    required this.title,
    required this.image,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(7),
        child: SizedBox(
          height: 106,

          width: MediaQuery.sizeOf(context).width - 40,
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
                                    title,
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
                                        subTitle,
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
                          value: progress,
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
