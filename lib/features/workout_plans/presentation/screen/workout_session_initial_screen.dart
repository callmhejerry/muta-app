import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/features/workout_plans/bloc/workout_session_bloc/workout_session_bloc.dart';
import 'package:muta_app/features/workout_plans/bloc/workout_session_bloc/workout_session_state.dart';

class WorkoutSessionInitialScreen extends StatefulWidget {
  final WorkoutSessionState state;
  const WorkoutSessionInitialScreen({super.key, required this.state});

  @override
  State<WorkoutSessionInitialScreen> createState() =>
      _WorkoutSessionInitialScreenState();
}

class _WorkoutSessionInitialScreenState
    extends State<WorkoutSessionInitialScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController animationController;
  late final Animation<int> countAnimation;
  late final Animation<double> progressAnimation;

  late final WorkoutSessionState state;

  @override
  void initState() {
    super.initState();
    animationController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 5),
    );
    countAnimation = IntTween(begin: 1, end: 5).animate(animationController);
    progressAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(animationController);
    state = widget.state;

    animationController.addListener(startWorkout);
  }

  void startWorkout() {
    if (animationController.status == AnimationStatus.completed) {
      Future.delayed(Duration(seconds: 3), () {
        if (mounted) {
          context.read<WorkoutSessionBloc>().nextExcercise();
        }
      });
    }
  }

  @override
  void dispose() {
    animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    animationController.forward();

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Gap(20),
          IconButton(
            onPressed: () {
              context.pop();
            },
            icon: Icon(Icons.arrow_back),
          ),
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
          Gap(100),
          Column(
            children: [
              Text(
                'READY TO GO',
                style: TextStyle(
                  color: AppColors.primaryColor,
                  fontWeight: FontWeight.w800,
                  fontSize: 28,
                ),
              ),
              Text(
                state.workoutPlanEntity.exercises[0].name.toUpperCase(),
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              Gap(30),
              Row(
                children: [
                  Spacer(),
                  Visibility.maintain(
                    visible: false,
                    child: IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.arrow_forward_ios, size: 30),
                    ),
                  ),
                  Gap(30),
                  SizedBox(
                    height: 122,
                    width: 122,
                    child: Stack(
                      fit: StackFit.expand,
                      alignment: Alignment.center,
                      children: [
                        Positioned.fill(
                          child: ColoredBox(color: Color(0xffF9FFFC)),
                        ),
                        Positioned.fill(
                          child: AnimatedBuilder(
                            animation: progressAnimation,
                            builder: (context, _) {
                              return CircularProgressIndicator(
                                value: progressAnimation.value,
                                color: AppColors.primaryColor,
                                backgroundColor: Color(0xffD0E5FD),
                                strokeWidth: 10,
                              );
                            },
                          ),
                        ),
                        Center(
                          child: AnimatedBuilder(
                            animation: countAnimation,
                            builder: (context, _) {
                              return Text(
                                "${countAnimation.value}",
                                style: TextStyle(
                                  fontSize: 45,
                                  fontWeight: FontWeight.w500,
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                  Gap(30),
                  ListenableBuilder(
                    listenable: animationController,
                    builder: (context, _) {
                      return Visibility.maintain(
                        visible:
                            animationController.status ==
                            AnimationStatus.completed,
                        child: IconButton(
                          onPressed: () {
                            context.read<WorkoutSessionBloc>().nextExcercise();
                          },
                          icon: Icon(Icons.arrow_forward_ios, size: 30),
                        ),
                      );
                    },
                  ),
                  Spacer(),
                ],
              ),
            ],
          ),
          Gap(17),
        ],
      ),
    );
  }
}
