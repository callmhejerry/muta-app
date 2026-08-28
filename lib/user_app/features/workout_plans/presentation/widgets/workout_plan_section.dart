import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/utils/load_wrappers.dart';
import 'package:muta_app/user_app/features/workout_plans/bloc/workout_screen_bloc/workout_screen_bloc.dart';
import 'package:muta_app/user_app/features/workout_plans/bloc/workout_screen_bloc/workout_screen_state.dart';
import 'package:muta_app/user_app/features/workout_plans/domain/entities/workout_plan_entity.dart';
import 'package:muta_app/user_app/features/workout_plans/presentation/widgets/workout_plan_card.dart';
import 'package:shimmer/shimmer.dart';

class WorkoutPlanSection extends StatelessWidget {
  const WorkoutPlanSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WorkoutScreenBloc, WorkoutScreenBlocState>(
      buildWhen: (p, n) => p.mode != n.mode,
      builder: (context, state) {
        final browse = state.mode as BrowseMode;
        final key = browse.currentKey;
        final cache =
            browse.feeds[key] ?? const PagingCache<WorkoutPlanEntity>();

        if (cache.status == StateStatus.loading) {
          return SliverFillRemaining(
            hasScrollBody: true,
            child: Shimmer.fromColors(
              baseColor: Colors.grey[300]!,
              highlightColor: Colors.grey[100]!,
              child: ListView.separated(
                itemCount: 4,
                padding: EdgeInsets.symmetric(horizontal: 20),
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
            ),
          );
        }
        if (cache.status == StateStatus.error) {
          return SliverFillRemaining(
            hasScrollBody: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    cache.errorMessage ?? "Failed to load workout plans",
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.primaryColor,
                    ),
                    onPressed: () =>
                        context.read<WorkoutScreenBloc>().onRetry('feed'),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
          );
        }

        if (cache.items.isEmpty) {
          return SliverFillRemaining(
            hasScrollBody: false,
            child: Center(child: Text('No Result found')),
          );
        }

        return SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          sliver: SliverList.separated(
            itemCount: cache.items.length,
            itemBuilder: (context, index) {
              final workoutPlans = cache.items[index];
              return SizedBox(
                height: 147,
                child: WorkoutPlanCard(workoutPlanEntity: workoutPlans),
              );
            },
            separatorBuilder: (context, index) => Gap(20),
          ),
        );
      },
    );
  }
}
