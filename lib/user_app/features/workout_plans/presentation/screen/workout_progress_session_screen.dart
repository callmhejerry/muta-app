import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/user_app/features/workout_plans/bloc/workout_session_bloc/workout_session_bloc.dart';
import 'package:muta_app/user_app/features/workout_plans/bloc/workout_session_bloc/workout_session_state.dart';
import 'package:muta_app/user_app/features/workout_plans/domain/entities/workout_exercise_entity.dart';
import 'package:muta_app/user_app/features/workout_plans/presentation/widgets/workout_detail_bottomsheet.dart';
import 'package:muta_app/user_app/features/workout_plans/utils/workout_rest_count_down_controller';

class WorkoutSessionProgressScreen extends StatefulWidget {
  final WorkoutSessionInProgressState state;
  const WorkoutSessionProgressScreen({super.key, required this.state});

  @override
  State<WorkoutSessionProgressScreen> createState() =>
      _WorkoutSessionProgressScreenState();
}

class _WorkoutSessionProgressScreenState
    extends State<WorkoutSessionProgressScreen>
    with SingleTickerProviderStateMixin {
  late final CountdownController countdownController;
  late final Animation<double> progressAnimation;
  late final AnimationController animationController;

  late final WorkoutSessionBloc workoutSessionBloc;
  final ValueNotifier<bool> isPaused = ValueNotifier(false);

  @override
  void initState() {
    super.initState();
    workoutSessionBloc = context.read<WorkoutSessionBloc>();
    final state = workoutSessionBloc.state;
    if (state.workoutPlanEntity.exercises[state.currentIndex].durationInSecs !=
        null) {
      final durationInSecs =
          state.workoutPlanEntity.exercises[state.currentIndex].durationInSecs;
      countdownController = CountdownController(
        duration: Duration(seconds: durationInSecs!),
      );
      animationController = AnimationController(
        vsync: this,
        duration: Duration(seconds: durationInSecs),
      );
      progressAnimation = Tween<double>(
        begin: 0.0,
        end: 1.0,
      ).animate(animationController);

      isPaused.addListener(() {
        if (isPaused.value) {
          countdownController.pause();
          animationController.stop();
        } else {
          countdownController.resume();
          animationController.forward();
        }
      });
      WidgetsBinding.instance.addPostFrameCallback((_) {
        countdownController.start();
        animationController.forward();
      });
    }
  }

  void restartCount() {
    animationController.reset();
    animationController.forward();
    countdownController.restart();
  }

  @override
  void dispose() {
    if (widget
            .state
            .workoutPlanEntity
            .exercises[widget.state.currentIndex]
            .durationInSecs !=
        null) {
      animationController.dispose();
      countdownController.dispose();
      isPaused.dispose();
    }
    super.dispose();
  }

  String formatDuration(Duration duration) {
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return "$minutes:$seconds";
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WorkoutSessionBloc, WorkoutSessionState>(
      buildWhen: (previous, current) {
        return current is WorkoutSessionInProgressState;
      },
      builder: (context, state) {
        return Stack(
          children: [
            Positioned.fill(
              child: SafeArea(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20.0,
                        vertical: 20,
                      ),
                      child: Column(
                        children: [
                          Row(
                            spacing: 8,
                            children: List.generate(
                              widget.state.workoutPlanEntity.exercises.length,
                              (index) {
                                return Expanded(
                                  child: Container(
                                    height: 5,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(50),
                                      color: index <= widget.state.currentIndex
                                          ? AppColors.primaryColor
                                          : Color(0xffDBDEE3),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                          Gap(21),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  InkWell(
                                    onTap: () {
                                      context.pop();
                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.all(4.0),
                                      child: Icon(Icons.arrow_back, size: 28),
                                    ),
                                  ),
                                  Visibility.maintain(
                                    visible: false,
                                    child: InkWell(
                                      onTap: () {},
                                      child: Padding(
                                        padding: const EdgeInsets.all(4.0),
                                        child: Icon(
                                          Icons.restart_alt,
                                          size: 28,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Text(
                                '${widget.state.currentIndex + 1} of ${widget.state.workoutPlanEntity.exercises.length}',
                                style: AppText.smallText.copyWith(
                                  color: AppColors.neutrals,
                                ),
                              ),
                              Row(
                                spacing: 10,
                                children: [
                                  if (widget
                                          .state
                                          .workoutPlanEntity
                                          .exercises[widget.state.currentIndex]
                                          .type ==
                                      WorkoutExerciseType.timeBased)
                                    InkWell(
                                      onTap: () {
                                        showDialog(
                                          context: context,
                                          builder: (context) {
                                            return Dialog(
                                              child: RestartDialog(
                                                restart: restartCount,
                                              ),
                                            );
                                          },
                                        );
                                      },
                                      child: Padding(
                                        padding: const EdgeInsets.all(4.0),
                                        child: Icon(
                                          Icons.restart_alt,
                                          size: 28,
                                        ),
                                      ),
                                    ),
                                  InkWell(
                                    onTap: () {
                                      showModalBottomSheet(
                                        context: context,
                                        isScrollControlled: true,
                                        constraints: BoxConstraints(
                                          maxHeight:
                                              MediaQuery.sizeOf(
                                                context,
                                              ).height *
                                              .9,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.only(
                                            topLeft: Radius.circular(45),
                                            topRight: Radius.circular(45),
                                          ),
                                        ),
                                        builder: (context) {
                                          return WorkoutDetailBottomSheet(
                                            currentIndex:
                                                widget.state.currentIndex,

                                            workoutExerciseInstructionType:
                                                widget.state.instructionType,
                                            workoutExerciseEntity: widget
                                                .state
                                                .workoutPlanEntity
                                                .exercises,
                                            workoutSessionBloc:
                                                workoutSessionBloc,
                                          );
                                        },
                                      );
                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.all(4.0),
                                      child: Icon(Icons.info_outline, size: 28),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Stack(
                        children: [
                          Positioned.fill(
                            child: Image.asset(
                              'assets/images/chat-bg.png',
                              fit: BoxFit.cover,
                            ),
                          ),
                          Center(
                            child:
                                widget
                                        .state
                                        .workoutPlanEntity
                                        .exercises[widget.state.currentIndex]
                                        .animation !=
                                    null
                                ? Image.network(
                                    widget
                                        .state
                                        .workoutPlanEntity
                                        .exercises[widget.state.currentIndex]
                                        .animation!,
                                    // loadingBuilder: (
                                    //   context,
                                    //   child,
                                    //   loadingProgress,
                                    // ) {
                                    //   return SizedBox.square(
                                    //     dimension: 30,
                                    //     child: CircularProgressIndicator(),
                                    //   );
                                    // },
                                    errorBuilder: (context, error, stackTrace) {
                                      return SvgPicture.asset(
                                        'assets/svgs/workout.svg',
                                      );
                                    },
                                  )
                                : SvgPicture.asset('assets/svgs/workout.svg'),
                          ),
                        ],
                      ),
                    ),
                    Gap(30),
                    switch (widget
                        .state
                        .workoutPlanEntity
                        .exercises[widget.state.currentIndex]
                        .type) {
                      WorkoutExerciseType.timeBased => ValueListenableBuilder(
                        valueListenable: countdownController.timeLeft,
                        builder: (context, value, child) {
                          return Text(
                            formatDuration(value),
                            style: TextStyle(
                              color: AppColors.primaryColor,
                              fontWeight: FontWeight.w800,
                              fontSize: 28,
                            ),
                          );
                        },
                      ),
                      WorkoutExerciseType.repsBased => Text(
                        "${widget.state.workoutPlanEntity.exercises[widget.state.currentIndex].reps} x",
                        style: TextStyle(
                          color: AppColors.primaryColor,
                          fontWeight: FontWeight.w800,
                          fontSize: 28,
                        ),
                      ),
                    },
                    Gap(7),
                    Text(
                      widget
                          .state
                          .workoutPlanEntity
                          .exercises[widget.state.currentIndex]
                          .name
                          .toUpperCase(),
                      style: AppText.bodyBase.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Gap(49),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Opacity(
                          opacity: widget.state.currentIndex > 0 ? 0.5 : 1,
                          child: IconButton(
                            onPressed: () {
                              workoutSessionBloc.prevExercise();
                            },
                            icon: Icon(Icons.arrow_back_ios),
                          ),
                        ),
                        Gap(26),
                        switch (widget
                            .state
                            .workoutPlanEntity
                            .exercises[widget.state.currentIndex]
                            .type) {
                          WorkoutExerciseType.timeBased => Stack(
                            alignment: Alignment.center,
                            children: [
                              SizedBox(
                                width: 139,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(50),
                                  child: ListenableBuilder(
                                    listenable: progressAnimation,
                                    builder: (context, child) {
                                      return LinearProgressIndicator(
                                        minHeight: 50,
                                        color: AppColors.primaryColor,
                                        backgroundColor: Color(0xffD0E5FD),
                                        value: progressAnimation.value,
                                      );
                                    },
                                  ),
                                ),
                              ),
                              ValueListenableBuilder(
                                valueListenable: isPaused,
                                builder: (context, value, child) {
                                  return IconButton(
                                    onPressed: () {
                                      isPaused.value = !value;
                                    },
                                    icon: Icon(
                                      value
                                          ? Icons.play_arrow_rounded
                                          : Icons.pause,
                                      size: 43,
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                          WorkoutExerciseType.repsBased => Icon(
                            Icons.check_circle,
                            color: AppColors.primaryColor,
                            size: 50,
                          ),
                        },
                        Gap(26),
                        IconButton(
                          onPressed: () {
                            workoutSessionBloc.toRestingState();
                          },
                          icon: Icon(Icons.arrow_forward_ios),
                        ),
                      ],
                    ),
                    Gap(50),
                  ],
                ),
              ),
            ),
            if (state is WorkoutSessionInProgressState &&
                state.stateStatus == StateStatus.loading)
              Positioned.fill(
                child: ModalBarrier(
                  dismissible: false,
                  color: Colors.black.withValues(alpha: .4),
                ),
              ),
            if (state is WorkoutSessionInProgressState &&
                state.stateStatus == StateStatus.loading)
              Align(
                alignment: Alignment.center,
                child: IntrinsicWidth(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SpinKitFadingCircle(
                          color: AppColors.primaryColor,
                          size: 25,
                        ),
                        Gap(20),
                        Text("Marking workout as done..."),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

class RestartDialog extends StatelessWidget {
  final VoidCallback restart;
  const RestartDialog({super.key, required this.restart});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: .all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: .circular(8),
      ),
      child: Column(
        mainAxisSize: .min,
        children: [
          Text(
            "Are you sure you want to restart\nthis workout?",
            textAlign: .center,
            style: TextStyle(fontSize: 15, fontWeight: .w600),
          ),
          Gap(30),
          Row(
            spacing: 20,
            children: [
              Expanded(
                child: AppSecondaryButton(
                  onTap: () {
                    context.pop();
                  },
                  child: Text(
                    "Cancel",
                    style: AppText.buttonText.copyWith(
                      color: AppColors.primaryColor,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: AppPrimaryButton(
                  onTap: () {
                    context.pop();
                    restart();
                  },
                  child: Text(
                    "Yes, restart",
                    style: AppText.buttonText.copyWith(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
