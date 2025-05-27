import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';

class HealthNuggetScreen extends StatefulWidget {
  const HealthNuggetScreen({super.key});

  @override
  State<HealthNuggetScreen> createState() => _HealthNuggetScreenState();
}

class _HealthNuggetScreenState extends State<HealthNuggetScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Gap(30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SvgPicture.asset('assets/svgs/white-logo.svg'),
                  Gap(20),
                  Expanded(
                    child: Row(
                      spacing: 20,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Column(
                          spacing: 2.4,
                          children: [
                            SvgPicture.asset('assets/svgs/fave-outlined.svg'),
                            Text(
                              '7.5k',
                              style: AppText.tinyText.copyWith(
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          spacing: 2.4,
                          children: [
                            SvgPicture.asset('assets/svgs/download.svg'),
                            Text(
                              '7.5k',
                              style: AppText.tinyText.copyWith(
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          spacing: 2.4,
                          children: [
                            SvgPicture.asset('assets/svgs/share.svg'),
                            Text(
                              '7.5k',
                              style: AppText.tinyText.copyWith(
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                        InkWell(
                          onTap: () => Navigator.pop(context),
                          child: SvgPicture.asset('assets/svgs/cancel.svg'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Gap(103),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        vertical: 10,
                        horizontal: 18,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(color: Color(0xffD0DCD9), width: 2),
                        borderRadius: BorderRadius.circular(50),
                      ),
                      child: Text(
                        'HEALTH NUGGET',
                        style: AppText.bodyBase.copyWith(
                          color: Color(0xffD0DCD9),
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),
                    ),
                    Gap(18),
                    Text(
                      'Do you know that regular physical activity helps you feel healthier, more energized, and keeps your blood flowing?',
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Gap(30),
            Align(
              alignment: Alignment.centerRight,
              child: SvgPicture.asset('assets/svgs/muta-fit-wave-1.svg'),
            ),
            Gap(20),
          ],
        ),
      ),
    );
  }
}
