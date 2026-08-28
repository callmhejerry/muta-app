import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/user_app/features/workout_plans/bloc/workout_screen_bloc/workout_screen_bloc.dart';

import 'package:muta_app/user_app/features/workout_plans/bloc/workout_screen_bloc/workout_screen_state.dart';
import 'package:muta_app/user_app/features/workout_plans/presentation/widgets/workout_plan_card.dart';

class WorkoutSearchScreenState extends StatelessWidget {
  final SearchMode state;
  final WorkoutScreenBloc workoutScreenBloc;
  final TextEditingController searchController;

  const WorkoutSearchScreenState({
    super.key,
    required this.state,
    required this.workoutScreenBloc,
    required this.searchController,
  });

  @override
  Widget build(BuildContext context) {
    return switch (state.results.status) {
      StateStatus.loading => SliverFillRemaining(
        child: Center(
          child: SpinKitFadingCircle(size: 24, color: AppColors.primaryColor),
        ),
      ),
      StateStatus.success => SliverPadding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
        sliver: SliverList.separated(
          itemBuilder: (context, index) {
            return WorkoutPlanCard(
              workoutPlanEntity: state.results.items[index],
            );
          },
          separatorBuilder: (context, index) => Gap(20),
          itemCount: state.results.items.length,
        ),
      ),
      StateStatus.empty => SliverFillRemaining(
        child: Center(
          child: Text(
            'No results found for "${state.query}"',
            textAlign: TextAlign.center,
            style: AppText.bodyBase.copyWith(color: Colors.grey),
          ),
        ),
      ),
      StateStatus.error => SliverFillRemaining(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: Icon(Icons.replay),
                onPressed: () {
                  workoutScreenBloc.searchForAWorkoutPlanByName(
                    name: searchController.text,
                  );
                },
              ),
              Text(
                'An error occurred while searching for\n"${state.query}"',
                textAlign: TextAlign.center,
                style: AppText.bodyBase.copyWith(color: Colors.red),
              ),
            ],
          ),
        ),
      ),
      _ => SliverToBoxAdapter(),
    };
  }
}
