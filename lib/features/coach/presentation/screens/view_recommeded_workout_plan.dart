import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/features/workout_plans/bloc/coach_recommended_workout_plan/coach_recommended_workout_plan_bloc.dart';
import 'package:muta_app/features/workout_plans/presentation/widgets/workout_plan_card.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/theme/app_colors.dart' show AppColors;
import '../../../workout_plans/bloc/coach_recommended_workout_plan/coach_recommended_workoutplan_bloc_state.dart';

class ViewRecommededWorkoutPlan extends StatelessWidget {
  static const name = "view-recommended-workoutplan";
  static const path = "/view-recommended-workoutplan";

  const ViewRecommededWorkoutPlan({
    super.key,
    required this.coachImage,
    required this.coachName,
    required this.isVerified,
    required this.coachId,
  });

  final String coachName;
  final String? coachImage;
  final bool isVerified;
  final String coachId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Workout Plans for you")),
      body: Padding(
        padding: .symmetric(horizontal: 24, vertical: 16),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 15,
                  backgroundImage: coachImage != null
                      ? Image(
                          image: CachedNetworkImageProvider(coachImage!),
                          errorBuilder: (context, error, stackTrace) =>
                              Image.asset('assets/images/avatar.png'),
                        ).image
                      : AssetImage('assets/images/avatar.png'),
                ),
                Gap(14),
                Text("Recommended by $coachName"),
                Gap(6),
                Icon(Icons.verified, color: AppColors.secondaryColor, size: 16),
              ],
            ),
            Gap(16),
            Expanded(
              child:
                  BlocBuilder<
                    CoachRecommendedWorkoutPlanBloc,
                    CoachRecommendedWorkoutplanBlocState
                  >(
                    builder: (context, state) {
                      if (state.recommendedWorkouts.isNotEmpty) {
                        return ListView.separated(
                          itemBuilder: (context, index) {
                            final workoutPlanEntity =
                                state.recommendedWorkouts[index];
                            return WorkoutPlanCard(
                              workoutPlanEntity: workoutPlanEntity,
                            );
                          },
                          separatorBuilder: (context, index) => Gap(16),
                          itemCount: state.recommendedWorkouts.length,
                        );
                      }

                      if (state.stateStatus == .loading) {
                        return Shimmer.fromColors(
                          baseColor: Colors.grey[300]!,
                          highlightColor: Colors.grey[100]!,
                          child: ListView.separated(
                            itemCount: 4,
                            itemBuilder: (context, index) {
                              return Container(
                                width: 280,
                                clipBehavior: Clip.antiAlias,
                                height: 151,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(7),
                                ),
                              );
                            },
                            separatorBuilder: (context, index) => Gap(20),
                          ),
                        );
                      }

                      if (state.stateStatus == .empty) {
                        return Center(
                          child: Column(
                            mainAxisSize: .min,
                            mainAxisAlignment: .center,
                            spacing: 23,
                            children: [
                              SvgPicture.asset("assets/svgs/document.svg"),
                              Text(
                                "No personalized workout plans for\nyou yet",
                                textAlign: .center,
                              ),
                            ],
                          ),
                        );
                      }

                      if (state.stateStatus == .error) {
                        return Center(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  state.errorMessage ??
                                      "Failed to load workout plans",
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 8),
                                FilledButton(
                                  style: FilledButton.styleFrom(
                                    backgroundColor: AppColors.primaryColor,
                                  ),
                                  onPressed: () => context
                                      .read<CoachRecommendedWorkoutPlanBloc>()
                                      .getCoachRecommenededWorkoutplans(
                                        coachId: coachId,
                                      ),
                                  child: const Text('Retry'),
                                ),
                              ],
                            ),
                          ),
                        );
                      }

                      return SizedBox();
                    },
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
