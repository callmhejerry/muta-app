import 'dart:ui';

import 'package:bodychart_heatmap/bodychart_heatmap.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/features/subscription/bloc/manage_subcription_bloc/manage_subcription_bloc.dart';
import 'package:muta_app/features/subscription/bloc/manage_subcription_bloc/manage_subscription_bloc_state.dart';
import 'package:muta_app/user_app/features/workout_plans/bloc/workout_session_bloc/workout_session_bloc.dart';
import 'package:muta_app/user_app/features/workout_plans/bloc/workout_session_bloc/workout_session_state.dart';
import 'package:muta_app/user_app/features/workout_plans/presentation/widgets/workout_detail_bottom_sheet_bottom_button.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

import '../../domain/entities/workout_exercise_entity.dart';

import 'package:muta_app/features/subscription/presentation/subscription_route.dart';

class WorkoutDetailBottomSheet extends StatefulWidget {
  final WorkoutExerciseInstructionType workoutExerciseInstructionType;
  final WorkoutSessionBloc? workoutSessionBloc;
  final List<WorkoutExerciseEntity> workoutExerciseEntity;
  final int currentIndex;
  const WorkoutDetailBottomSheet({
    super.key,
    required this.workoutExerciseInstructionType,
    required this.workoutExerciseEntity,
    required this.workoutSessionBloc,
    required this.currentIndex,
  });

  @override
  State<WorkoutDetailBottomSheet> createState() =>
      _WorkoutDetailBottomSheetState();
}

class _WorkoutDetailBottomSheetState extends State<WorkoutDetailBottomSheet> {
  late WorkoutExerciseInstructionType? selectedValue;
  late WorkoutExerciseEntity workoutExerciseEntity;
  late YoutubePlayerController? youtubePlayerController;

  late int currentIndex;

  @override
  void initState() {
    super.initState();
    selectedValue = widget.workoutExerciseInstructionType;
    currentIndex = widget.currentIndex;
    workoutExerciseEntity = widget.workoutExerciseEntity[currentIndex];
    youtubePlayerController = workoutExerciseEntity.ytLink != null
        ? YoutubePlayerController(
            initialVideoId:
                YoutubePlayer.convertUrlToId(workoutExerciseEntity.ytLink!) ??
                '',
            flags: const YoutubePlayerFlags(
              autoPlay: false,
              mute: false,
              isLive: false,
            ),
          )
        : null;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 29, vertical: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(workoutExerciseEntity.name, style: AppText.bodyLarge),
              InkWell(
                onTap: () {
                  context.pop();
                },
                child: Padding(
                  padding: const EdgeInsets.all(6.0),
                  child: Icon(Icons.close),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(
                  width: double.infinity,
                  height: 225,
                  child:
                      selectedValue ==
                              WorkoutExerciseInstructionType.animation &&
                          youtubePlayerController != null
                      ? Stack(
                          children: [
                            Image.asset(
                              'assets/images/chat-bg.png',
                              width: double.infinity,
                              height: 225,
                              fit: BoxFit.cover,
                            ),
                            Center(
                              child:
                                  widget
                                          .workoutExerciseEntity[widget
                                              .currentIndex]
                                          .animation !=
                                      null
                                  ? Image.network(
                                      widget
                                          .workoutExerciseEntity[widget
                                              .currentIndex]
                                          .animation!,
                                      loadingBuilder:
                                          (context, child, loadingProgress) {
                                            if (loadingProgress == null) {
                                              return child;
                                            }

                                            return SizedBox.square(
                                              dimension: 30,
                                              child:
                                                  CircularProgressIndicator(),
                                            );
                                          },
                                      errorBuilder:
                                          (context, error, stackTrace) {
                                            return SvgPicture.asset(
                                              'assets/svgs/workout.svg',
                                            );
                                          },
                                    )
                                  : SvgPicture.asset('assets/svgs/workout.svg'),
                            ),
                          ],
                        )
                      : BlocBuilder<
                          ManageSubcriptionBloc,
                          ManageSubscriptionBlocState
                        >(
                          builder: (context, state) {
                            return Stack(
                              children: [
                                Positioned.fill(
                                  child: YoutubePlayer(
                                    controller: youtubePlayerController!,
                                    onReady: () {
                                      // youtubePlayerController?.play();
                                    },
                                    showVideoProgressIndicator: true,
                                    progressIndicatorColor:
                                        AppColors.primaryColor,
                                    bottomActions: [
                                      CurrentPosition(),
                                      ProgressBar(isExpanded: true),
                                    ],
                                  ),
                                ),
                                if (state.activeSubscriptionPlanEntity == null)
                                  Positioned.fill(
                                    child: BackdropFilter(
                                      filter: ImageFilter.blur(
                                        sigmaX: 5,
                                        sigmaY: 5,
                                      ),
                                      child: ColoredBox(
                                        color: Colors.black.withValues(
                                          alpha: .5,
                                        ),
                                      ),
                                    ),
                                  ),
                                if (state.activeSubscriptionPlanEntity == null)
                                  Center(
                                    child: Text(
                                      'Upgrade to Premium to use feature',
                                      style: TextStyle(
                                        fontSize: 17,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                              ],
                            );
                          },
                        ),
                ),
                Gap(35),
                CupertinoSlidingSegmentedControl(
                  groupValue: selectedValue,
                  thumbColor:
                      selectedValue == WorkoutExerciseInstructionType.coachGuide
                      ? AppColors.accent
                      : AppColors.primaryColor,
                  backgroundColor: Color(0xffEFEDED),
                  children: {
                    WorkoutExerciseInstructionType.animation: Padding(
                      padding: EdgeInsetsGeometry.symmetric(
                        horizontal: 16,
                        vertical: 9,
                      ),
                      child: Text(
                        "Animation",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color:
                              selectedValue ==
                                  WorkoutExerciseInstructionType.animation
                              ? Colors.white
                              : Color(0xff8D929A),
                        ),
                      ),
                    ),
                    WorkoutExerciseInstructionType.coachGuide: Padding(
                      padding: EdgeInsetsGeometry.symmetric(
                        horizontal: 16,
                        vertical: 9,
                      ),
                      child: Text(
                        "Coach Guide",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color:
                              selectedValue ==
                                  WorkoutExerciseInstructionType.coachGuide
                              ? Colors.white
                              : Color(0xff8D929A),
                        ),
                      ),
                    ),
                  },
                  onValueChanged: (value) {
                    if (value == null) return;
                    setState(() {
                      selectedValue = value;
                    });

                    widget.workoutSessionBloc?.switchInstructionType(value);
                  },
                ),
                Gap(30),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (workoutExerciseEntity.durationInSecs != null)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'DURATION',
                              style: TextStyle(fontWeight: FontWeight.w700),
                            ),
                            Text(
                              '${workoutExerciseEntity.durationInSecs}s',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                color: AppColors.neutrals,
                              ),
                            ),
                          ],
                        ),
                      Gap(30),
                      Text(
                        'INSTRUCTIONS',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                      Gap(16),
                      Text(
                        workoutExerciseEntity.instruction,
                        style: AppText.tinyText.copyWith(
                          color: AppColors.neutrals,
                        ),
                      ),
                      Gap(30),
                      Text(
                        'FOCUS AREA',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                      Gap(16),
                      Wrap(
                        spacing: 16,
                        runSpacing: 16,
                        children: workoutExerciseEntity.focusArea.map((fa) {
                          return Container(
                            padding: EdgeInsets.symmetric(
                              vertical: 6,
                              horizontal: 20,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: AppColors.primaryColor10,
                            ),
                            child: Row(
                              spacing: 5,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  fa.title,
                                  style: AppText.tinyText.copyWith(
                                    color: AppColors.neutrals,
                                  ),
                                ),
                                Container(
                                  height: 6,
                                  width: 6,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: fa.isSelected
                                        ? AppColors.primaryColor
                                        : Color(0xff89BEFA),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                      Gap(30),
                      SizedBox(
                        width: double.infinity,
                        height: 269,
                        child: BodyHeatmap(
                          selectedParts: Map.fromIterable(
                            workoutExerciseEntity.focusArea,
                            key: (element) {
                              return (element as WorkoutExerciseFocusArea).title
                                  .toLowerCase();
                            },
                            value: (element) {
                              if ((element as WorkoutExerciseFocusArea)
                                  .isSelected) {
                                return 2;
                              } else {
                                return 1;
                              }
                            },
                          ),
                          baseColor: AppColors.primaryColor,
                          unselectedColor: const Color(0xFFCCCCCC),
                          width: 269,
                          showLegend: false,
                          legendAlignment: MainAxisAlignment.end,
                          intensityLevels: 2,
                        ),
                      ),
                      Gap(30),
                      Text(
                        'COMMON MISTAKES TO AVOID',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Gap(16),
                      Column(
                        spacing: 25,
                        children: List.generate(
                          workoutExerciseEntity.mistakesToAvoid.length,
                          (index) {
                            return Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              spacing: 14,
                              children: [
                                Container(
                                  height: 20,
                                  width: 20,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Color(0xffE7F2FE),
                                  ),
                                  child: Text(
                                    (index + 1).toString(),
                                    style: AppText.tinyText.copyWith(
                                      color: AppColors.primaryColor,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Text(
                                    workoutExerciseEntity
                                        .mistakesToAvoid[index],
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                      Gap(30),
                      Text(
                        'BREATHING TIPS',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Gap(16),
                      Column(
                        spacing: 25,
                        children: List.generate(
                          workoutExerciseEntity.breathingTips.length,
                          (index) {
                            return Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              spacing: 14,
                              children: [
                                Container(
                                  height: 20,
                                  alignment: Alignment.center,
                                  width: 20,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Color(0xffE7F2FE),
                                  ),
                                  child: Text(
                                    (index + 1).toString(),
                                    style: AppText.tinyText.copyWith(
                                      color: AppColors.primaryColor,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Text(
                                    workoutExerciseEntity.breathingTips[index],
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                      Gap(16),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        Container(
          padding: EdgeInsets.only(
            top: 28,
            left: 29,
            right: 20,
            bottom: MediaQuery.paddingOf(context).bottom + 16,
          ),
          decoration: BoxDecoration(
            border: Border(top: BorderSide(color: Color(0xffF2F2F2))),
          ),
          child:
              BlocBuilder<ManageSubcriptionBloc, ManageSubscriptionBlocState>(
                builder: (context, state) {
                  if (state.activeSubscriptionPlanEntity != null) {
                    return WorkoutDetailBottomSheetBottomButton(
                      onNext:
                          currentIndex < widget.workoutExerciseEntity.length - 1
                          ? () {
                              if (currentIndex <
                                  widget.workoutExerciseEntity.length - 1) {
                                setState(() {
                                  currentIndex++;
                                  workoutExerciseEntity = widget
                                      .workoutExerciseEntity[currentIndex];
                                });
                              }
                            }
                          : null,
                      onPrev: currentIndex > 0
                          ? () {
                              if (currentIndex > 0) {
                                setState(() {
                                  currentIndex--;
                                  workoutExerciseEntity = widget
                                      .workoutExerciseEntity[currentIndex];
                                });
                              }
                            }
                          : null,
                      currentIndex: currentIndex,
                      totalIndex: widget.workoutExerciseEntity.length,
                    );
                  }
                  return AppPremiumButton(
                    child: Text(
                      'Upgrade to Premium',
                      style: AppText.buttonText,
                    ),
                    onTap: () {
                      const PremuimNoticeRoute().push(context);
                    },
                  );
                },
              ),
        ),
      ],
    );
  }
}
