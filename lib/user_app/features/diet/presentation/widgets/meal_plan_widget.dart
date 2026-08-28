import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/user_app/features/diet/bloc/diet_plan_bloc/diet_plan_bloc.dart';
import 'package:muta_app/user_app/features/diet/bloc/diet_plan_bloc/diet_plan_bloc_state.dart';
import 'package:muta_app/user_app/features/diet/domain/entities/daily_meal_breakdown_entity.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MealPlanWidget extends StatelessWidget {
  final MealEntity meal;
  final DateTime? day;
  final VoidCallback markAsEaten;
  const MealPlanWidget({
    super.key,
    required this.meal,
    required this.markAsEaten,
    required this.day,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraint) {
        final maxWidth = MediaQuery.sizeOf(context).width;
        final width = maxWidth - 40;

        return BlocSelector<DietPlanBloc, DietPlanBlocState, MealEntity>(
          selector: (state) {
            if (state is DietPlanBlocWithMealPlanState) {
              for (final week in state.mealPlans) {
                for (final d in week.mealPlans) {
                  for (final m in d.meals) {
                    if (m.id == meal.id) return m;
                  }
                }
              }
            }
            return meal;
          },

          builder: (context, meal) {
            return Opacity(
              opacity: day == null
                  ? 1
                  : !(day!.isAfter(DateTime.now()))
                  ? 1
                  : .5,
              child: Container(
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
                            MealType.unknown => 'assets/svgs/breakfast.svg',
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
                      style: AppText.tinyText.copyWith(
                        color: AppColors.neutrals,
                      ),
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
                                'Recommended Time: ${DateFormat('hh:mm a').format(DateTime.now().copyWith(hour: meal.recommendedTime.hour, minute: meal.missedBy.minute))}',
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
                              'Missed By: ${DateFormat('hh:mm a').format(DateTime.now().copyWith(hour: meal.missedBy.hour, minute: meal.missedBy.minute))}',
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

                    switch (meal.getAccurateMealStatus(
                      day: day,
                      dietPlanStatus: context
                          .select<DietPlanBloc, DietPlanStatus>(
                            (bloc) => bloc.state.status,
                          ),
                    )) {
                      MealPlanStatus.initial => InkWell(
                        borderRadius: BorderRadius.circular(40),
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
                            Icon(
                              Icons.close,
                              color: Color(0xffFF5252),
                              size: 16,
                            ),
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
                        size: 18,
                        color: AppColors.primaryColor,
                      ),
                    },
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
