import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/features/onboarding/screens/getting_things_ready_screen.dart';
import 'package:muta_app/features/onboarding/screens/widgets/fitness_level_card.dart';

enum FitnessLevel { beginner, intermediate, advance }

class FitnessLevelPage extends StatefulWidget {
  const FitnessLevelPage({super.key, required this.onPrevious});

  final VoidCallback onPrevious;

  @override
  State<FitnessLevelPage> createState() => _FitnessLevelPageState();
}

class _FitnessLevelPageState extends State<FitnessLevelPage> {
  var selectedFitnessLevel = FitnessLevel.beginner;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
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
                  setState(() {
                    selectedFitnessLevel = FitnessLevel.beginner;
                  });
                },
                levelContent: [
                  'Low-impact movements',
                  'Slower pace, more guidance',
                  'Build core strength and form',
                ],
                isSelected: selectedFitnessLevel == FitnessLevel.beginner,
              ),
              Gap(24),
              FitnessLevelCard.intermediate(
                onTap: () {
                  setState(() {
                    selectedFitnessLevel = FitnessLevel.intermediate;
                  });
                },
                levelContent: [
                  'Moderate-intensity routines',
                  'Mix of cardio and strength',
                  'Progressively challenging workouts',
                ],
                isSelected: selectedFitnessLevel == FitnessLevel.intermediate,
              ),
              Gap(24),
              FitnessLevelCard.advance(
                onTap: () {
                  setState(() {
                    selectedFitnessLevel = FitnessLevel.advance;
                  });
                },
                levelContent: [
                  'High-intensity & complex movements',
                  'Fast-paced, performance-driven',
                  'Advanced strength & endurance focus',
                ],
                isSelected: selectedFitnessLevel == FitnessLevel.advance,
              ),
              Gap(40),
              AppPrimaryButton(
                onTap: () {
                  context.pushNamed(GettingThingsReadyScreen.name);
                },
                child: Text("Finish", style: AppText.buttonText),
              ),
              Gap(20),
              TextButton(
                onPressed: () {
                  widget.onPrevious();
                },
                child: Text(
                  'Back',
                  style: AppText.bodyBase.copyWith(
                    color: AppColors.primaryColor,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
