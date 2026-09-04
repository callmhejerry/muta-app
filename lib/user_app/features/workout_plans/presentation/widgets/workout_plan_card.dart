import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/core/utils/int_extention.dart';
import 'package:muta_app/user_app/features/workout_plans/bloc/recommend_workout_bloc/recommend_workout_bloc.dart';
import 'package:muta_app/user_app/features/workout_plans/domain/entities/workout_plan_entity.dart';

import '../routes/coach_workout_route.dart';
import '../routes/workout_route.dart';

class WorkoutPlanCard extends StatelessWidget {
  final WorkoutPlanEntity workoutPlanEntity;
  const WorkoutPlanCard({super.key, required this.workoutPlanEntity});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if (AppConfig.userType == .coach) {
          context.read<RecommendWorkoutBloc>().setWorkoutId(
            workoutPlanEntity.id,
          );
          CoachWorkoutDetailsRoute($extra: workoutPlanEntity).push(context);
        } else {
          WorkoutDetailsRoute($extra: workoutPlanEntity).push(context);
        }
      },
      child: Container(
        width: 280,
        clipBehavior: Clip.antiAlias,
        height: 151,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(7)),
        child: Stack(
          children: [
            Positioned.fill(
              child: workoutPlanEntity.image == null
                  ? Image.asset(
                      'assets/images/yoga-woman.jpg',
                      fit: BoxFit.cover,
                      color: Colors.black,
                      colorBlendMode: BlendMode.plus,
                    )
                  : CachedNetworkImage(
                      imageUrl: workoutPlanEntity.image!,
                      fit: BoxFit.cover,
                      color: Colors.black,
                      errorWidget: (context, url, error) => Image.asset(
                        'assets/images/yoga-woman.jpg',
                        fit: BoxFit.cover,
                        color: Colors.black,
                        colorBlendMode: BlendMode.plus,
                      ),
                      colorBlendMode: BlendMode.plus,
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
                        workoutPlanEntity.category.name,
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
                            workoutPlanEntity.title,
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
                                                '${workoutPlanEntity.caloriesToBurn} Kcal',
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
                                                '${workoutPlanEntity.averageTimeInMinutes} Min',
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
                                              '${workoutPlanEntity.users.formatNumber()} users',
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
                                              '${workoutPlanEntity.rating.formatNumber()} rated',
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
