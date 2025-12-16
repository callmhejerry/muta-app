import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/features/home/presentation/widgets/current_plan_card.dart';
import 'package:muta_app/features/workout_plans/bloc/workout_screen_bloc/workout_screen_bloc.dart';
import 'package:muta_app/features/workout_plans/bloc/workout_screen_bloc/workout_screen_state.dart';
import 'package:muta_app/features/workout_plans/presentation/screen/workout_details_screen.dart';
import 'package:shimmer/shimmer.dart';

class OngoingWorkoutPlanSecion extends StatelessWidget {
  const OngoingWorkoutPlanSecion({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WorkoutScreenBloc, WorkoutScreenBlocState>(
      buildWhen: (p, n) => p.ongoing != n.ongoing,
      builder: (context, state) {
        final o = state.ongoing;
        switch (o.status) {
          case StateStatus.loading:
            return SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Shimmer.fromColors(
                  baseColor: Colors.grey[300]!,
                  highlightColor: Colors.grey[100]!,
                  child: Column(
                    spacing: 8,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 70,
                        height: 14,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(7),
                        ),
                      ),
                      Container(
                        height: 106,

                        width: MediaQuery.sizeOf(context).width - 40,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(7),
                        ),
                      ),
                      Gap(20),
                    ],
                  ),
                ),
              ),
            );
          case StateStatus.success:
            final items = o.data!;
            if (items.isEmpty) return const SliverToBoxAdapter();

            return SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (o.status == StateStatus.success &&
                        o.data!.isNotEmpty) ...[
                      Text(
                        "Continue Plan",
                        style: AppText.bodyBase.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Gap(8),
                    ],
                    SizedBox(
                      height: 107,
                      child: SizedBox(
                        height: 120,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (context, index) {
                            final workoutPlanEntity = items[index];

                            return CurrentPlanCard(
                              progress:
                                  workoutPlanEntity.daysCompleted /
                                  workoutPlanEntity.progress.length,
                              image: workoutPlanEntity.workoutPlanEntity.image,
                              subTitle:
                                  '${workoutPlanEntity.daysCompleted} days completed (${workoutPlanEntity.daysCompleted}/${workoutPlanEntity.progress.length})',
                              title: workoutPlanEntity.workoutPlanEntity.title,
                              onTap: () {
                                context.pushNamed(
                                  WorkoutDetailsScreen.name,
                                  extra: workoutPlanEntity.workoutPlanEntity,
                                );
                              },
                            );
                          },
                          separatorBuilder: (context, index) => Gap(10),
                          itemCount: items.length,
                        ),
                      ),
                    ),
                    Gap(20),
                  ],
                ),
              ),
            );
          default:
            return SliverToBoxAdapter(child: SizedBox.shrink());
        }
      },
    );
  }
}
