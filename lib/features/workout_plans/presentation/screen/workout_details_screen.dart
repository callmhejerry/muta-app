import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/features/home/presentation/widgets/workout_program_widge.dart';
import 'package:muta_app/features/workout_plans/bloc/workout_session_bloc/workout_session_bloc.dart';
import 'package:muta_app/features/workout_plans/entities/workout_plan_entity.dart';
import 'package:muta_app/features/workout_plans/presentation/screen/workout_display_screen.dart';

class WorkoutDetailsScreen extends StatelessWidget {
  static const name = 'workout-details';
  static const path = '/workout-details';
  const WorkoutDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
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
                                "Lower body training",
                                style: AppText.bodyLarge,
                              ),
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
                      "The lower abdomen and hips are the most difficult areas of the body to reduce when we are on a diet. Even so, in this area, especially the legs as a whole, you can reduce weight even if you don't use tools.",
                      style: AppText.smallText.copyWith(
                        fontWeight: FontWeight.normal,
                        color: AppColors.neutrals,
                      ),
                    ),
                    Divider(height: 24 + 24, color: Color(0xffD1D5DB)),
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
              itemCount: WorkoutPlanEntity.sample.exercises.length,
              itemBuilder: (context, index) {
                return Padding(
                  key: ValueKey(index),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: WorkoutProgramWidget(
                    index: index,
                    workoutPlanEntity: WorkoutPlanEntity.sample,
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
                                  workoutPlan: WorkoutPlanEntity.sample,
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
      ),
    );
  }
}
