import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/enums/fitness_level.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/shared_features/onboarding/blocs/onboarding_bloc/onboarding_bloc.dart';
import 'package:muta_app/shared_features/onboarding/blocs/onboarding_bloc/onboarding_state.dart';
import 'package:muta_app/shared_features/onboarding/presentation/screens/widgets/fitness_level_card.dart';

class FitnessLevelPage extends StatefulWidget {
  const FitnessLevelPage({super.key});

  @override
  State<FitnessLevelPage> createState() => _FitnessLevelPageState();
}

class _FitnessLevelPageState extends State<FitnessLevelPage> {
  OnboardingBloc get onboardingBloc => context.read<OnboardingBloc>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: BlocBuilder<OnboardingBloc, OnboardingBlocState>(
            builder: (context, state) {
              return Column(
                children: [
                  Text(
                    "What's your current fitness level?",
                    style: AppText.bodyLarge,
                  ),
                  Gap(12),
                  Text(
                    "This helps us recommend workouts that suit your strength and experience.",
                    style: AppText.smallText,
                    textAlign: TextAlign.center,
                  ),
                  Gap(30),
                  FitnessLevelCard.beginner(
                    onTap: () {
                      onboardingBloc.addFitnessLevel(
                        fitnessLevel: FitnessLevel.beginner,
                      );
                    },
                    levelContent: [
                      'Low-impact movements',
                      'Slower pace, more guidance',
                      'Build core strength and form',
                    ],
                    isSelected: state.fitnessLevel == FitnessLevel.beginner,
                  ),
                  Gap(24),
                  FitnessLevelCard.intermediate(
                    onTap: () {
                      onboardingBloc.addFitnessLevel(
                        fitnessLevel: FitnessLevel.intermediate,
                      );
                    },
                    levelContent: [
                      'Moderate-intensity routines',
                      'Mix of cardio and strength',
                      'Progressively challenging workouts',
                    ],
                    isSelected: state.fitnessLevel == FitnessLevel.intermediate,
                  ),
                  Gap(24),
                  FitnessLevelCard.advance(
                    onTap: () {
                      onboardingBloc.addFitnessLevel(
                        fitnessLevel: FitnessLevel.advanced,
                      );
                    },
                    levelContent: [
                      'High-intensity & complex movements',
                      'Fast-paced, performance-driven',
                      'Advanced strength & endurance focus',
                    ],
                    isSelected: state.fitnessLevel == FitnessLevel.advanced,
                  ),
                  Gap(40),
                  AppPrimaryButton(
                    onTap: () {
                      onboardingBloc.submit(context: context);
                    },
                    child: Text("Finish", style: AppText.buttonText),
                  ),
                  Gap(20),
                  TextButton(
                    onPressed: () {
                      onboardingBloc.goBack();
                    },
                    child: Text(
                      'Back',
                      style: AppText.bodyBase.copyWith(
                        color: AppColors.primaryColor,
                      ),
                    ),
                  ),
                  Gap(20),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
