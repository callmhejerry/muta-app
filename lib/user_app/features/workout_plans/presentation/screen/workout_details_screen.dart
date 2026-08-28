import 'package:muta_app/user_app/features/workout_plans/domain/entities/daily_workout_plan_entity.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/user_app/features/workout_plans/bloc/recommend_workout_bloc/recommend_workout_bloc_state.dart';
import 'package:muta_app/user_app/features/workout_plans/presentation/widgets/workout_program_widge.dart';
import 'package:muta_app/user_app/features/workout_plans/bloc/workout_details_bloc/workout_details_bloc.dart';
import 'package:muta_app/user_app/features/workout_plans/bloc/workout_details_bloc/workout_details_bloc_state.dart';
import 'package:muta_app/user_app/features/workout_plans/bloc/workout_session_bloc/workout_session_bloc.dart';
import 'package:muta_app/user_app/features/workout_plans/bloc/workout_session_bloc/workout_session_state.dart';
import 'package:muta_app/user_app/features/workout_plans/domain/repositories/i_workout_plan_repository.dart';
import 'package:muta_app/user_app/features/workout_plans/presentation/screen/workout_display_screen.dart';
import 'package:muta_app/user_app/features/workout_plans/presentation/widgets/workout_detail_bottomsheet.dart';
import 'package:muta_app/locator.dart';

import '../../bloc/recommend_workout_bloc/recommend_workout_bloc.dart'
    show RecommendWorkoutBloc;

class WorkoutDetailsScreen extends StatefulWidget {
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
      floatingActionButton: AppConfig.userType == UserType.coach
          ? BlocBuilder<RecommendWorkoutBloc, RecommendWorkoutBlocState>(
              builder: (context, state) {
                if (state.workoutId == null || state.userId == null) {
                  return SizedBox.shrink();
                }

                return FloatingActionButton.extended(
                  onPressed: () {
                    context.read<RecommendWorkoutBloc>().recommendWorkoutPlan();
                  },
                  backgroundColor: AppColors.primaryColor,
                  label: state.stateStatus == .loading
                      ? SpinKitFadingCircle(color: Colors.white, size: 30)
                      : Text(
                          "Recommend",
                          style: AppText.bodyBase.copyWith(color: Colors.white),
                        ),
                );
              },
            )
          : null,
      body: BlocBuilder<WorkoutDetailsBloc, WorkoutDetailsBlocState>(
        builder: (context, state) {
          final workoutPlan = state.workoutPlanEntity;
          final selectedDayWorkoutPlan =
              state.workoutPlanDays[state.selectedDayIndex.clamp(
                0,
                state.workoutPlanDays.length - 1,
              )];

          return SafeArea(
            top: false,
            bottom: false,
            child: Stack(
              children: [
                Positioned.fill(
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
                                child: workoutPlan.image != null
                                    ? CachedNetworkImage(
                                        imageUrl: workoutPlan.image!,
                                        fit: BoxFit.cover,
                                        errorWidget: (context, url, error) {
                                          return Image.asset(
                                            'assets/images/dead-lift.jpg',
                                            fit: BoxFit.cover,
                                          );
                                        },
                                      )
                                    : Image.asset(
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
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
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
                                      spacing:
                                          state.workoutPlanStatus ==
                                              WorkoutPlanStatus.inProgress
                                          ? 10
                                          : 0,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          workoutPlan.title,
                                          style: AppText.bodyLarge,
                                        ),
                                        if (state.workoutPlanStatus ==
                                            WorkoutPlanStatus.inProgress)
                                          Row(
                                            spacing: 4,
                                            children: [
                                              Icon(
                                                Icons
                                                    .play_circle_outline_rounded,
                                                color: AppColors.neutrals,
                                                size: 16,
                                              ),
                                              Text(
                                                '${workoutPlan.dailyWorkoutPlan.length} rounds completed (5/${workoutPlan.dailyWorkoutPlan.length})',
                                                style: AppText.smallText
                                                    .copyWith(
                                                      color: AppColors.neutrals,
                                                    ),
                                              ),
                                            ],
                                          ),
                                      ],
                                    ),
                                  ),

                                  if (AppConfig.userType == UserType.user)
                                    InkWell(
                                      onTap: () {
                                        switch (state.workoutPlanStatus) {
                                          case WorkoutPlanStatus.inProgress:
                                          case WorkoutPlanStatus.completed:
                                            workoutDetailsBloc
                                                .restartWorkoutPlan();
                                            break;
                                          case WorkoutPlanStatus.notStarted:
                                            workoutDetailsBloc
                                                .joinWorkoutPlan();
                                            break;
                                          default:
                                        }
                                      },
                                      child: ClipOval(
                                        child: Container(
                                          height: 40,
                                          width: 40,
                                          decoration: BoxDecoration(
                                            color: switch (state
                                                .workoutPlanStatus) {
                                              WorkoutPlanStatus.initial =>
                                                AppColors.primaryColor,
                                              WorkoutPlanStatus.notStarted =>
                                                AppColors.primaryColor,
                                              WorkoutPlanStatus.inProgress =>
                                                Colors.red,
                                              WorkoutPlanStatus.completed =>
                                                AppColors.primaryColor,
                                            },
                                          ),
                                          child: Center(
                                            child: Icon(
                                              switch (state.workoutPlanStatus) {
                                                WorkoutPlanStatus.initial =>
                                                  Icons.play_arrow,
                                                WorkoutPlanStatus.notStarted =>
                                                  Icons.play_arrow,
                                                WorkoutPlanStatus.inProgress =>
                                                  Icons.stop,
                                                WorkoutPlanStatus.completed =>
                                                  Icons.repeat,
                                              },
                                              color: Colors.white,
                                            ),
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
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                          color: index == state.selectedDayIndex
                                              ? Color(0xffE2F0FF)
                                              : Color(0xffF9F9F9),
                                          border: Border.all(
                                            color:
                                                index == state.selectedDayIndex
                                                ? Color(0xff5EA9FF)
                                                : Color(0xffEFEFEF),
                                            width: 1,
                                          ),
                                        ),
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 8,
                                        ),
                                        child:
                                            BlocSelector<
                                              WorkoutDetailsBloc,
                                              WorkoutDetailsBlocState,
                                              DailyWorkoutPlanEntity
                                            >(
                                              selector: (state) {
                                                return state
                                                    .workoutPlanEntity
                                                    .dailyWorkoutPlan
                                                    .firstWhere(
                                                      (d) =>
                                                          d.id ==
                                                          currentDayWorkout.id,
                                                      orElse: () =>
                                                          currentDayWorkout,
                                                    );
                                              },
                                              builder: (context, currentDayWorkout) {
                                                return Column(
                                                  spacing: 4,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    Text(
                                                      "Day ${currentDayWorkout.dayNumber}",
                                                      style: AppText.tinyText
                                                          .copyWith(
                                                            fontWeight:
                                                                FontWeight.w600,
                                                          ),
                                                    ),
                                                    Text(
                                                      DateFormat(
                                                        "MMM d",
                                                      ).format(
                                                        currentDayWorkout.date,
                                                      ),
                                                      style: TextStyle(
                                                        fontSize: 11,
                                                        color:
                                                            AppColors.neutrals,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                      ),
                                                    ),
                                                    if (currentDayWorkout
                                                        .isCompleted)
                                                      FittedBox(
                                                        child: Text(
                                                          "Completed",
                                                          style: AppText
                                                              .tinyText
                                                              .copyWith(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontSize: 9,
                                                              ),
                                                        ),
                                                      ),
                                                  ],
                                                );
                                              },
                                            ),
                                      ),
                                    );
                                  },
                                  separatorBuilder: (context, index) => Gap(16),
                                ),
                              ),
                              Gap(4),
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
                              if (state.workoutPlanStatus ==
                                  WorkoutPlanStatus.inProgress)
                                Text.rich(
                                  TextSpan(
                                    children: [
                                      TextSpan(
                                        text:
                                            '${selectedDayWorkoutPlan.getNumberOfExercisesCompleted()}',
                                        style: AppText.bodyBase,
                                      ),
                                      TextSpan(
                                        text:
                                            '/${selectedDayWorkoutPlan.exercises.length}',
                                        style: AppText.tinyText,
                                      ),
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
                              onTap: () {
                                showModalBottomSheet(
                                  context: context,
                                  isScrollControlled: true,
                                  constraints: BoxConstraints(
                                    maxHeight:
                                        MediaQuery.sizeOf(context).height * .9,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(45),
                                      topRight: Radius.circular(45),
                                    ),
                                  ),
                                  builder: (context) {
                                    return WorkoutDetailBottomSheet(
                                      workoutExerciseInstructionType:
                                          WorkoutExerciseInstructionType
                                              .animation,
                                      workoutExerciseEntity:
                                          selectedDayWorkoutPlan.exercises,
                                      currentIndex: index,
                                      workoutSessionBloc: null,
                                    );
                                  },
                                );
                              },
                              workoutExerciseEntity: workoutExercise,
                            ),
                          );
                        },
                        separatorBuilder: (context, index) => Gap(16),
                      ),
                      SliverGap(16),
                      if (AppConfig.userType == UserType.user)
                        SliverToBoxAdapter(
                          child: SafeArea(
                            top: false,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                              ),
                              child: AppPrimaryButton(
                                child: Text(switch (state.workoutPlanStatus) {
                                  WorkoutPlanStatus.inProgress =>
                                    'Continue Workout',
                                  WorkoutPlanStatus.notStarted =>
                                    'Join Workout Plan',
                                  WorkoutPlanStatus.completed =>
                                    'Restart Workout',
                                  _ => 'Start Workout',
                                }, style: AppText.buttonText),
                                onTap: () {
                                  if (state.workoutPlanStatus ==
                                      WorkoutPlanStatus.inProgress) {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) {
                                          return BlocProvider(
                                            create: (context) =>
                                                WorkoutSessionBloc(
                                                  workoutPlanId: state
                                                      .workoutPlanEntity
                                                      .id,
                                                  workoutPlanRepository:
                                                      sl<
                                                        IWorkoutPlanRepository
                                                      >(),
                                                  dailyWorkoutPlan:
                                                      state
                                                          .workoutPlanDays[state
                                                          .selectedDayIndex],
                                                ),
                                            child: WorkoutDisplayScreen(
                                              onWorkoutCompleted:
                                                  (dailyWorkout) {
                                                    workoutDetailsBloc
                                                        .markWorkoutAsComplete(
                                                          dailyWorkout,
                                                          context: context,
                                                        );
                                                  },
                                            ),
                                          );
                                        },
                                      ),
                                    );
                                  } else if (state.workoutPlanStatus ==
                                      WorkoutPlanStatus.notStarted) {
                                    workoutDetailsBloc.joinWorkoutPlan();
                                  } else if (state.workoutPlanStatus ==
                                      WorkoutPlanStatus.completed) {
                                    workoutDetailsBloc.restartWorkoutPlan();
                                  }
                                },
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),

                if (state.stateStatus == StateStatus.loading)
                  Positioned.fill(
                    child: ModalBarrier(
                      dismissible: false,
                      color: Colors.black.withValues(alpha: .4),
                    ),
                  ),
                if (state.stateStatus == StateStatus.loading)
                  Align(
                    alignment: Alignment.center,
                    child: SpinKitFadingCircle(
                      color: AppColors.primaryColor,
                      size: 25,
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
