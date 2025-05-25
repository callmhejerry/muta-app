import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/features/home/widgets/current_plan_card.dart';
import 'package:muta_app/features/home/widgets/daily_challenge_card.dart';
import 'package:muta_app/features/home/widgets/health_nugget_card.dart';
import 'package:muta_app/features/home/widgets/home_plan_card.dart';
import 'package:muta_app/features/home/widgets/quick_stat_card.dart';
import 'package:muta_app/features/home/widgets/weekly_challenge_card.dart';

class HomeScreen extends StatelessWidget {
  static const name = 'home';
  static const path = '/';
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.only(
                  top: 15.63,
                  bottom: 15.63,
                  left: 20,
                  right: 20,
                ),
                child: Row(
                  children: [
                    ClipOval(
                      child: Container(
                        height: 36,
                        width: 36,
                        color: AppColors.primaryColor,
                      ),
                    ),
                    Gap(10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Good morning, Joel",
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              height: 1.6,
                            ),
                          ),
                          Text(
                            'Remember to drink water this morning',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Gap(20),
                    Badge(
                      child: Icon(
                        Icons.notifications_outlined,
                        color: Color(0xff777777),
                        size: 24,
                      ),
                    ),
                  ],
                ),
              ),
              HealthNuggetCard(),
              Gap(20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Row(
                  spacing: 19,
                  children: [
                    Expanded(child: DailyChallengeCard()),

                    Expanded(child: WeeklyChallengeCard()),
                  ],
                ),
              ),
              Gap(20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Text(
                  "Continue Plan",
                  style: AppText.bodyBase.copyWith(fontWeight: FontWeight.w600),
                ),
              ),
              Gap(8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: CurrentPlanCard(),
              ),
              Gap(20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Quick Stats (Last 7 days)',
                      style: AppText.smallText.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppColors.brandBlack,
                      ),
                    ),
                    InkWell(
                      onTap: () {},
                      child: Text(
                        'Go to Analysis',
                        style: AppText.smallText.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Gap(8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: QuickStatCard(),
              ),
              Gap(20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Text(
                          'Recommended Plans',
                          style: AppText.smallText.copyWith(
                            fontWeight: FontWeight.w600,
                            color: AppColors.brandBlack,
                          ),
                        ),
                        InkWell(
                          onTap: () {},

                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Icon(
                              Icons.info_outline,
                              color: Color(0xff777777),
                              size: 18,
                            ),
                          ),
                        ),
                      ],
                    ),
                    InkWell(
                      onTap: () {},
                      child: Text(
                        'View all',
                        style: AppText.smallText.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Gap(8),
              SizedBox(
                height: 151,
                child: ListView.separated(
                  separatorBuilder: (context, index) => Gap(24),
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  itemBuilder: (context, index) {
                    return HomePlanCard();
                  },
                  itemCount: 6,
                  scrollDirection: Axis.horizontal,
                ),
              ),
              Gap(20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Text(
                          'Popular Plans',
                          style: AppText.smallText.copyWith(
                            fontWeight: FontWeight.w600,
                            color: AppColors.brandBlack,
                          ),
                        ),
                        InkWell(
                          onTap: () {},

                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Icon(
                              Icons.info_outline,
                              color: Color(0xff777777),
                              size: 18,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Gap(8),
              SizedBox(
                height: 151,
                child: ListView.separated(
                  separatorBuilder: (context, index) => Gap(24),
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  itemBuilder: (context, index) {
                    return HomePlanCard();
                  },
                  itemCount: 6,
                  scrollDirection: Axis.horizontal,
                ),
              ),
              Gap(20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Text(
                          'Recommended Diet Plans',
                          style: AppText.smallText.copyWith(
                            fontWeight: FontWeight.w600,
                            color: AppColors.brandBlack,
                          ),
                        ),
                      ],
                    ),
                    InkWell(
                      onTap: () {},
                      child: Text(
                        'View all',
                        style: AppText.smallText.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Gap(8),
              SizedBox(
                height: 122,
                child: ListView.separated(
                  separatorBuilder: (context, index) => Gap(24),
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  itemBuilder: (context, index) {
                    return Container(
                      width: 280,
                      clipBehavior: Clip.antiAlias,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(7),
                      ),
                      child: Stack(
                        children: [
                          Positioned(
                            height: 271,
                            width: 504,
                            left: -122,
                            top: -88,
                            child: Image.asset(
                              'assets/images/food.jpg',
                              fit: BoxFit.cover,
                              color: Colors.black,
                              colorBlendMode: BlendMode.plus,
                            ),
                          ),
                          Positioned.fill(
                            child: Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    Colors.black.withValues(alpha: 1),
                                    Colors.black.withValues(alpha: 0),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          Positioned.fill(
                            child: Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    Color(0xff060f48).withValues(alpha: .82),
                                    Color(0xff060f48).withValues(alpha: 0),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          Positioned.fill(
                            child: Padding(
                              padding: EdgeInsets.only(
                                top: 16,
                                left: 20,
                                right: 20,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Lean Muscle Meal Plan',
                                    style: AppText.bodyBase.copyWith(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Gap(4),
                                  Text(
                                    'High-protein, low-carb • 1500 kcal/day',
                                    style: AppText.tinyText.copyWith(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Gap(13),
                                  Flexible(
                                    child: SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      child: Row(
                                        spacing: 10,
                                        children: List.generate(3, (index) {
                                          return DietCardChip();
                                        }),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                  itemCount: 6,
                  scrollDirection: Axis.horizontal,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class DietCardChip extends StatelessWidget {
  const DietCardChip({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 6, horizontal: 8),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white),
        borderRadius: BorderRadius.circular(40),
      ),
      child: Text(
        'Weight Gain',
        style: AppText.tinyText.copyWith(fontSize: 10, color: Colors.white),
      ),
    );
  }
}
