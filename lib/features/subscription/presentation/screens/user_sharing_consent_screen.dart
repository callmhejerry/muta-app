import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';

class UserSharingConsentScreen extends StatelessWidget {
  const UserSharingConsentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: .symmetric(horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: .center,
                  children: [
                    SvgPicture.asset('assets/svgs/shield.svg'),
                    Spacer(flex: 23),
                    Text(
                      'Share fitness data with coach',
                      style: AppText.bodyLarge,
                    ),
                    Spacer(flex: 16),
                    Text(
                      'To personalize your workouts and track your progress, your coach needs access to some of your fitness information.',
                      style: AppText.smallText,
                      textAlign: .center,
                    ),
                    Spacer(flex: 54),
                    Container(
                      padding: .symmetric(horizontal: 24, vertical: 27),
                      decoration: BoxDecoration(
                        color: AppColors.accent.withValues(alpha: .1),
                        borderRadius: .circular(10),
                        border: .all(color: AppColors.accent),
                      ),
                      child: Column(
                        spacing: 8,
                        crossAxisAlignment: .start,
                        children:
                            [
                                  "Workout history",
                                  'Fitness progress',
                                  'Check-ins & feedback',
                                ]
                                .map(
                                  (title) => Row(
                                    spacing: 7,
                                    children: [
                                      Icon(
                                        Icons.check,
                                        color: Color(0xff333333),
                                      ),
                                      Text(
                                        title,
                                        style: TextStyle(
                                          color: Color(0xff333333),
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                                .toList(),
                      ),
                    ),
                    Spacer(flex: 54),
                    Row(
                      spacing: 26,
                      children: [
                        Expanded(
                          child: AppSecondaryButton(
                            onTap: () {
                              Navigator.pop(context, false);
                            },
                            color: AppColors.accent,
                            child: Text(
                              "Not now",
                              style: AppText.secButtonText.copyWith(
                                color: AppColors.accent,
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: AppPremiumButton(
                            child: Text(
                              "Allow access",
                              style: AppText.buttonText.copyWith(
                                color: Colors.white,
                              ),
                            ),
                            onTap: () {
                              Navigator.pop(context, true);
                            },
                          ),
                        ),
                      ],
                    ),
                    Spacer(flex: 58),
                  ],
                ),
              ),
            ),
            Align(
              alignment: .centerRight,
              child: SvgPicture.asset('assets/svgs/wave.svg'),
            ),
            Gap(17),
          ],
        ),
      ),
    );
  }
}
