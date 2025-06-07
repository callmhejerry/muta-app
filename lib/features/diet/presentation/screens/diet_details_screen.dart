import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/features/diet/presentation/widgets/meal_plan_widget.dart';

class DietDetailsScreen extends StatelessWidget {
  static const name = 'diet-details';
  static const path = '/diet-details';
  const DietDetailsScreen({super.key});

  static goTo(BuildContext context) {
    context.pushNamed(name);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: SizedBox(
              height: 257,
              width: double.infinity,
              child: Stack(
                children: [
                  Positioned.fill(
                    left: 0,
                    right: 0,
                    child: Image.asset(
                      'assets/images/food.jpg',
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          end: Alignment.bottomCenter,
                          begin: Alignment.topCenter,
                          stops: [0, 0.9],
                          colors: [
                            Colors.white.withValues(alpha: 0),
                            Colors.white,
                          ],
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 23,
                    left: 20,
                    right: 20,
                    child: SafeArea(
                      bottom: false,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          InkWell(
                            onTap: () {
                              context.pop();
                            },
                            child: Icon(Icons.arrow_back, color: Colors.white),
                          ),
                          SvgPicture.asset(
                            'assets/logo/app_logo.svg',
                            colorFilter: ColorFilter.mode(
                              Colors.white,
                              BlendMode.srcIn,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 14,
                children: [
                  Row(
                    spacing: 20,
                    children: [
                      Expanded(
                        child: Column(
                          spacing: 10,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Lean Muscle Meal Plan",
                              style: AppText.bodyLarge,
                            ),
                            Row(
                              spacing: 4,
                              children: [
                                Icon(
                                  Icons.play_circle_outline_rounded,
                                  color: AppColors.neutrals,
                                  size: 16,
                                ),
                                Text(
                                  '5 rounds completed (5/12)',
                                  style: AppText.smallText.copyWith(
                                    color: AppColors.neutrals,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      ClipOval(
                        child: Container(
                          height: 40,
                          width: 40,
                          decoration: BoxDecoration(
                            color: AppColors.primaryColor,
                          ),
                          child: Center(
                            child: Icon(Icons.play_arrow, color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Text(
                    "Fuel your gains with clean, high-protein meals designed to build lean muscle without excess fat. Perfect for strength training and toning goals.",
                    style: AppText.smallText.copyWith(
                      fontWeight: FontWeight.normal,
                      color: AppColors.neutrals,
                    ),
                  ),
                  Divider(height: 24 + 24, color: Color(0xffD1D5DB)),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '30-Day Meal Plan',
                    style: AppText.bodyLarge.copyWith(
                      color: AppColors.neutrals,
                    ),
                  ),
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(text: '2', style: AppText.bodyBase),
                        TextSpan(text: '/12', style: AppText.tinyText),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverGap(16),
          SliverList.separated(
            itemBuilder: (context, index) {
              return DayMealPlanWidget(day: index + 1);
            },
            separatorBuilder: (context, index) => Gap(16),
            itemCount: 7,
          ),
          SliverGap(30),
          SliverToBoxAdapter(
            child: Container(
              height: 38,
              padding: EdgeInsets.symmetric(horizontal: 16),
              margin: EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: Color(0xffDCDCDC),
                borderRadius: BorderRadius.circular(50),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(4),
                    child: Icon(
                      Icons.arrow_back_ios,
                      size: 16,
                      color: Colors.black45,
                    ),
                  ),
                  Text(
                    'Week 1',
                    style: AppText.smallText.copyWith(
                      fontWeight: FontWeight.w600,
                      color: Colors.black45,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(4),
                    child: Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                      color: Colors.black45,
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverGap(16),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                spacing: 10,
                children: List.generate(4, (index) {
                  return Expanded(
                    child: Container(
                      height: 5,
                      decoration: BoxDecoration(
                        color:
                            index == 0 ? Color(0xff5BA4F8) : Color(0xffE5E7EB),
                        borderRadius: BorderRadius.circular(50),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
          SliverGap(30),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: AppPrimaryButton(
                onTap: () {},
                child: Text('Start Plan', style: AppText.buttonText),
              ),
            ),
          ),
          SliverGap(30),
        ],
      ),
    );
  }
}

class DayMealPlanWidget extends StatelessWidget {
  final int day;
  const DayMealPlanWidget({super.key, required this.day});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        spacing: 8,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Day $day (June 1)',
            style: AppText.bodyBase.copyWith(color: AppColors.neutrals),
          ),
          SizedBox(
            height: 228,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return MealPlanWidget();
              },
              separatorBuilder: (context, index) => Gap(10),
              itemCount: 4,
            ),
          ),
        ],
      ),
    );
  }
}
