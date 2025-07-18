import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/features/diet/entities/daily_meal_breakdown_entity.dart';

class MealPlanWidget extends StatelessWidget {
  final DailyMealBreakdownEntity meal;
  final VoidCallback markAsEaten;
  const MealPlanWidget({
    super.key,
    required this.meal,
    required this.markAsEaten,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraint) {
        final maxWidth = MediaQuery.sizeOf(context).width;
        final width = maxWidth - 40;

        return ListenableBuilder(
          listenable: meal,
          builder: (context, _) {
            return Container(
              padding: EdgeInsets.all(18),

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
                        switch (meal.mealType) {
                          MealType.breakfast => 'assets/svgs/breakfast.svg',
                          MealType.snack => 'assets/svgs/snack.svg',
                          MealType.lunch => 'assets/svgs/lunch.svg',
                          MealType.dinner => 'assets/svgs/dinner.svg',
                        },
                        colorFilter: ColorFilter.mode(
                          Color(0xff062549),
                          BlendMode.srcIn,
                        ),
                      ),
                      Text(
                        meal.mealType.name.toUpperCase(),
                        style: AppText.tinyText.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  Spacer(),
                  Text(
                    meal.title,
                    style: AppText.bodyBase.copyWith(height: 1.4),
                  ),
                  Spacer(),
                  Text(
                    '${meal.carbs}g carbs · ${meal.protein}g protein · ${meal.fats}g fat · ${meal.calories} kcal',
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
                              'Recommended Time: ${DateFormat('hh:mm a').format(meal.recommendedTime)}',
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
                            'Missed By: ${DateFormat('hh:mm a').format(meal.recommendedTime)}',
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

                  switch (meal.status) {
                    MealPlanStatus.initial => InkWell(
                      onTap: markAsEaten,
                      child: Container(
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
                    ),
                    MealPlanStatus.missed => Container(
                      height: 30,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(40),
                        color: Color(0xffFFEEEE),
                      ),
                      child: Row(
                        spacing: 8,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Missed',
                            style: AppText.tinyText.copyWith(
                              color: Color(0xffFF5252),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Icon(Icons.close, color: Color(0xffFF5252), size: 16),
                        ],
                      ),
                    ),
                    MealPlanStatus.eaten => Container(
                      height: 30,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(40),
                        color: Color(0xffE7F2FE),
                      ),
                      child: Row(
                        spacing: 8,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Eaten',
                            style: AppText.tinyText.copyWith(
                              color: AppColors.primaryColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Icon(
                            Icons.check,
                            color: AppColors.primaryColor,
                            size: 16,
                          ),
                        ],
                      ),
                    ),
                    MealPlanStatus.none => Opacity(
                      opacity: .5,
                      child: Container(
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
                    ),
                    MealPlanStatus.loading => SpinKitFadingCircle(
                      size: 30,
                      color: AppColors.primaryColor,
                    ),
                  },
                ],
              ),
            );
          },
        );
      },
    );
  }
}
