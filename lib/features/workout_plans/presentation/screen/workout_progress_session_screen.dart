import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/features/workout_plans/bloc/workout_session_bloc/workout_session_bloc.dart';
import 'package:muta_app/features/workout_plans/bloc/workout_session_bloc/workout_session_state.dart';
import 'package:muta_app/features/workout_plans/entities/workout_exercise_entity.dart';
import 'package:muta_app/features/workout_plans/presentation/widgets/workout_detail_bottomsheet.dart';

class WorkoutSessionProgressScreen extends StatelessWidget {
  final WorkoutSessionInProgressState state;
  const WorkoutSessionProgressScreen({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final workoutSessionBloc = context.read<WorkoutSessionBloc>();

    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20),
            child: Column(
              children: [
                Row(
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
                                index <= state.currentIndex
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
                              child: Icon(Icons.restart_alt, size: 28),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      '${state.currentIndex + 1} of ${state.workoutPlanEntity.exercises.length}',
                      style: AppText.smallText.copyWith(
                        color: AppColors.neutrals,
                      ),
                    ),
                    Row(
                      spacing: 10,
                      children: [
                        InkWell(
                          onTap: () {},
                          child: Padding(
                            padding: const EdgeInsets.all(4.0),
                            child: Icon(Icons.restart_alt, size: 28),
                          ),
                        ),
                        InkWell(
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
                                  currentIndex: state.currentIndex,

                                  workoutExerciseInstructionType:
                                      state.instructionType,
                                  workoutExerciseEntity:
                                      state.workoutPlanEntity.exercises,
                                  workoutSessionBloc: workoutSessionBloc,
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
                Center(child: SvgPicture.asset('assets/svgs/workout.svg')),
              ],
            ),
          ),
          Gap(30),
          switch (state.workoutPlanEntity.exercises[state.currentIndex].type) {
            WorkoutExerciseType.timeBased => Text(
              "00:16",
              style: TextStyle(
                color: AppColors.primaryColor,
                fontWeight: FontWeight.w800,
                fontSize: 28,
              ),
            ),
            WorkoutExerciseType.repsBased => Text(
              "${state.workoutPlanEntity.exercises[state.currentIndex].reps} x",
              style: TextStyle(
                color: AppColors.primaryColor,
                fontWeight: FontWeight.w800,
                fontSize: 28,
              ),
            ),
          },
          Gap(7),
          Text(
            state.workoutPlanEntity.exercises[state.currentIndex].name
                .toUpperCase(),
            style: AppText.bodyBase.copyWith(fontWeight: FontWeight.w600),
          ),
          Gap(49),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(onPressed: () {}, icon: Icon(Icons.arrow_back_ios)),
              Gap(26),
              switch (state
                  .workoutPlanEntity
                  .exercises[state.currentIndex]
                  .type) {
                WorkoutExerciseType.timeBased => Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 139,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(50),
                        child: LinearProgressIndicator(
                          minHeight: 50,
                          color: AppColors.primaryColor,
                          backgroundColor: Color(0xffD0E5FD),
                          value: .3,
                        ),
                      ),
                    ),
                    Icon(Icons.play_arrow_rounded, size: 43),
                  ],
                ),
                WorkoutExerciseType.repsBased => Icon(
                  Icons.check_circle,
                  color: AppColors.primaryColor,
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
    );
  }
}
