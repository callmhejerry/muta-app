import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/features/workout_plans/bloc/workout_screen_bloc/workout_screen_bloc.dart';
import 'package:muta_app/features/workout_plans/bloc/workout_screen_bloc/workout_screen_bloc_state.dart';
import 'package:muta_app/features/workout_plans/presentation/widgets/workout_plan_card.dart';

class WorkoutSearchScreenState extends StatelessWidget {
  final WorkoutScreenSearchState state;
  final WorkoutScreenBloc dietScreenBloc;
  final TextEditingController searchController;

  const WorkoutSearchScreenState({
    super.key,
    required this.state,
    required this.dietScreenBloc,
    required this.searchController,
  });

  @override
  Widget build(BuildContext context) {
    return switch (state.state) {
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
              workoutPlanEntity: state.searchResults[index],
            );
          },
          separatorBuilder: (context, index) => Gap(20),
          itemCount: state.searchResults.length,
        ),
      ),
      StateStatus.empty => SliverFillRemaining(
        child: Center(
          child: Text(
            'No results found for "${state.searchQuery}"',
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
                  dietScreenBloc.searchForAWorkoutPlanByName(
                    name: searchController.text,
                  );
                },
              ),
              Text(
                'An error occurred while searching for\n"${state.searchQuery}"',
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
