import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/features/workout_plans/bloc/workout_session_bloc/workout_session_bloc.dart';
import 'package:muta_app/features/workout_plans/bloc/workout_session_bloc/workout_session_state.dart';
import 'package:muta_app/features/workout_plans/entities/workout_exercise_entity.dart';
import 'package:muta_app/features/workout_plans/utils/workout_rest_count_down_controller';

class WorkoutSessionRestingScreen extends StatefulWidget {
  final WorkoutSessionState state;
  const WorkoutSessionRestingScreen({super.key, required this.state});

  @override
  State<WorkoutSessionRestingScreen> createState() =>
      _WorkoutSessionRestingScreenState();
}

class _WorkoutSessionRestingScreenState
    extends State<WorkoutSessionRestingScreen> {
  final countDownTimerController = CountdownController(
    duration: Duration(seconds: 60),
  );
  late final WorkoutSessionState state;

  @override
  void initState() {
    super.initState();
    state = widget.state;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      countDownTimerController.start();
    });
  }

  @override
  void dispose() {
    countDownTimerController.dispose();
    super.dispose();
  }

  String getWorkoutTypeString() {
    final type =
        widget
            .state
            .workoutPlanEntity
            .exercises[widget.state.currentIndex]
            .type;
    final reps =
        widget
            .state
            .workoutPlanEntity
            .exercises[widget.state.currentIndex]
            .reps;
    final time =
        widget
            .state
            .workoutPlanEntity
            .exercises[widget.state.currentIndex]
            .durationInSecs;

    switch (type) {
      case WorkoutExerciseType.repsBased:
        return '${reps}x';
      case WorkoutExerciseType.timeBased:
        return '${time}s';
    }
  }

  String formatDuration(Duration duration) {
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return "$minutes:$seconds";
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Gap(20),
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
                  child: Column(
                    spacing: 19,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'REST',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 23,
                          height: 1.6,
                        ),
                      ),
                      ValueListenableBuilder(
                        valueListenable: countDownTimerController.timeLeft,
                        builder: (context, value, child) {
                          return Text(
                            formatDuration(value),
                            style: TextStyle(
                              fontSize: 45,
                              fontWeight: FontWeight.w600,
                              color: Color(0xff474141),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Row(
              spacing: 8,
              children: List.generate(
                state.workoutPlanEntity.exercises.length,
                (index) {
                  return Expanded(
                    child: Container(
                      height: 5,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        color:
                            index <= widget.state.currentIndex
                                ? AppColors.primaryColor
                                : Color(0xffDBDEE3),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          Gap(40),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 10,
            children: [
              Text(
                'NEXT',
                style: AppText.smallText.copyWith(fontWeight: FontWeight.w600),
              ),
              Text(
                '${widget.state.currentIndex + 1}/${widget.state.workoutPlanEntity.exercises.length}',
                style: AppText.smallText.copyWith(
                  color: AppColors.primaryColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          Gap(17),
          Row(
            spacing: 10,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "${widget.state.workoutPlanEntity.exercises[widget.state.currentIndex].name.toUpperCase()} • ${getWorkoutTypeString()}",
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
              ),
              Icon(Icons.info_outline),
            ],
          ),
          Gap(10),
          // widget.state.workoutPlanEntity.exercises[widget.state.currentIndex].name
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

                            loadingBuilder: (context, child, loadingProgress) {
                              if (loadingProgress == null) {
                                return child;
                              }

                              return SizedBox.square(
                                dimension: 30,
                                child: CircularProgressIndicator(),
                              );
                            },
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
          Gap(20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Row(
              spacing: 26,
              children: [
                Expanded(
                  child: AppSecondaryButton(
                    child: Text("Add 20s", style: AppText.secButtonText),
                    onTap: () {
                      countDownTimerController.addExtraTime(
                        const Duration(seconds: 20),
                      );
                    },
                  ),
                ),
                Expanded(
                  child: AppPrimaryButton(
                    child: Text("Skip", style: AppText.buttonText),
                    onTap: () {
                      context.read<WorkoutSessionBloc>().nextExcercise();
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
