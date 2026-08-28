import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/user_app/features/diet/bloc/coach_recommended_diet_plan/coach_recommended_diet_plan_bloc.dart';
import 'package:muta_app/user_app/features/workout_plans/bloc/coach_recommended_workout_plan/coach_recommended_workout_plan_bloc.dart';

import '../../../../user_app/features/diet/bloc/coach_recommended_diet_plan/coach_recommended_dietplan_bloc_state.dart';
import '../../../../user_app/features/workout_plans/bloc/coach_recommended_workout_plan/coach_recommended_workoutplan_bloc_state.dart';

class PlansButton extends StatelessWidget {
  final VoidCallback onTapWorkoutPlans;
  final VoidCallback onTapDietPlans;

  const PlansButton({
    super.key,
    required this.onTapWorkoutPlans,
    required this.onTapDietPlans,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 14,
      children: [
        Expanded(
          child:
              BlocBuilder<
                CoachRecommendedWorkoutPlanBloc,
                CoachRecommendedWorkoutplanBlocState
              >(
                builder: (context, state) {
                  return InkWell(
                    borderRadius: BorderRadius.circular(7),
                    onTap: onTapWorkoutPlans,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 36,
                        vertical: 9,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xffE5E7F3),
                        borderRadius: BorderRadius.circular(7),
                        border: Border.all(color: Color(0xffD1D5DB)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        spacing: 5,
                        children: [
                          Flexible(
                            child: FittedBox(
                              child: Text(
                                "Workout Plans",
                                style: AppText.smallText.copyWith(
                                  color: AppColors.brandBlack,
                                ),
                              ),
                            ),
                          ),
                          if (AppConfig.userType == .coach)
                            Icon(Icons.add, size: 14)
                          else if (state.recommendedWorkouts.isNotEmpty)
                            Badge.count(
                              count: state.recommendedWorkouts.length,
                            ),
                        ],
                      ),
                    ),
                  );
                },
              ),
        ),
        Expanded(
          child:
              BlocBuilder<
                CoachRecommendedDietPlanBloc,
                CoachRecommendedDietPlanBlocState
              >(
                builder: (context, state) {
                  return InkWell(
                    onTap: onTapDietPlans,
                    borderRadius: BorderRadius.circular(7),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 36,
                        vertical: 9,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xffE5E7F3),
                        border: Border.all(color: Color(0xffD1D5DB)),
                        borderRadius: BorderRadius.circular(7),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        spacing: 5,
                        children: [
                          Flexible(
                            child: FittedBox(
                              child: Text(
                                "Diet Plans",
                                style: AppText.smallText.copyWith(
                                  color: AppColors.brandBlack,
                                ),
                              ),
                            ),
                          ),

                          if (AppConfig.userType == .coach)
                            Icon(Icons.add, size: 14)
                          else if (state.recommendedDiets.isNotEmpty)
                            Badge.count(count: state.recommendedDiets.length),
                        ],
                      ),
                    ),
                  );
                },
              ),
        ),
      ],
    );
  }
}
