import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/features/home/presentation/widgets/workout_program_widge.dart';
import 'package:muta_app/features/workout_plans/bloc/workout_details_bloc/workout_details_bloc.dart';
import 'package:muta_app/features/workout_plans/bloc/workout_details_bloc/workout_details_bloc_state.dart';
import 'package:muta_app/features/workout_plans/bloc/workout_session_bloc/workout_session_bloc.dart';
import 'package:muta_app/features/workout_plans/entities/workout_plan_entity.dart';
import 'package:muta_app/features/workout_plans/presentation/screen/workout_display_screen.dart';

class WorkoutDetailsScreen extends StatefulWidget {
  static const name = 'workout-details';
  static const path = '/workout-details';
  const WorkoutDetailsScreen({super.key});

  @override
  State<WorkoutDetailsScreen> createState() => _WorkoutDetailsScreenState();
}

class _WorkoutDetailsScreenState extends State<WorkoutDetailsScreen> {
  late final WorkoutDetailsBloc workoutDetailsBloc;

  @override
  void initState() {
    super.initState();
    workoutDetailsBloc = context.read<WorkoutDetailsBloc>();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<WorkoutDetailsBloc, WorkoutDetailsBlocState>(
        builder: (context, state) {
          final workoutPlan = state.workoutPlanEntity;
          final selectedDayWorkoutPlan =
              state.workoutPlanDays[state.selectedDayIndex];

          return SafeArea(
            top: false,
            child: CustomScrollView(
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
                            'assets/images/dead-lift.jpg',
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
                                  child: Icon(
                                    Icons.arrow_back,
                                    color: Colors.white,
                                  ),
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
                                    workoutPlan.title,
                                    style: AppText.bodyLarge,
                                  ),
                                  // if(state.)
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
                                  child: Icon(
                                    Icons.play_arrow,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        Text(
                          workoutPlan.description,
                          style: AppText.smallText.copyWith(
                            fontWeight: FontWeight.normal,
                            color: AppColors.neutrals,
                          ),
                        ),
                        Divider(height: 10, color: Color(0xffD1D5DB)),
                        Container(
                          height: 83,
                          padding: EdgeInsets.symmetric(vertical: 8),
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: state.workoutPlanDays.length,
                            itemBuilder: (context, index) {
                              final currentDayWorkout =
                                  state.workoutPlanDays[index];

                              return InkWell(
                                onTap: () {
                                  workoutDetailsBloc.selectWorkoutDay(
                                    index: index,
                                  );
                                },
                                child: Container(
                                  width: 67,
                                  height: 67,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    color:
                                        index == 6
                                            ? Color(0xffE2F0FF)
                                            : Color(0xffF9F9F9),
                                    border: Border.all(
                                      color:
                                          index == 6
                                              ? Color(0xff5EA9FF)
                                              : Color(0xffEFEFEF),
                                      width: 1,
                                    ),
                                  ),
                                  padding: EdgeInsets.symmetric(horizontal: 8),
                                  child: Column(
                                    spacing: 4,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        "Day ${currentDayWorkout.dayNumber}",
                                        style: AppText.tinyText.copyWith(
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      Text(
                                        "Jan 12",
                                        style: TextStyle(
                                          fontSize: 11,
                                          color: AppColors.neutrals,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      if (currentDayWorkout.isCompleted)
                                        FittedBox(
                                          child: Text(
                                            "Completed",
                                            style: AppText.tinyText.copyWith(
                                              fontWeight: FontWeight.w600,
                                              fontSize: 9,
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              );
                            },
                            separatorBuilder: (context, index) => Gap(16),
                          ),
                        ),
                        Gap(15),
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
                        Text('Rounds', style: AppText.bodyLarge),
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
                  itemCount: selectedDayWorkoutPlan.exercises.length,
                  itemBuilder: (context, index) {
                    final workoutExercise =
                        selectedDayWorkoutPlan.exercises[index];
                    return Padding(
                      key: ValueKey(index),
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: WorkoutProgramWidget(
                        workoutExerciseEntity: workoutExercise,
                      ),
                    );
                  },
                  separatorBuilder: (context, index) => Gap(16),
                ),
                SliverGap(16),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: AppPrimaryButton(
                      child: Text("Start workout", style: AppText.buttonText),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) {
                              return BlocProvider(
                                create:
                                    (context) => WorkoutSessionBloc(
                                      dailyWorkoutPlan:
                                          WorkoutPlanEntity
                                              .sample
                                              .dailyWorkoutPlan[0],
                                    ),
                                child: WorkoutDisplayScreen(),
                              );
                            },
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
