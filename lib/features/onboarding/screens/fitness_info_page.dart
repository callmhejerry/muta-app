import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/features/onboarding/screens/widgets/fitness_info_text_field.dart';

class FitnessInfoPage extends StatefulWidget {
  final VoidCallback onContinue;
  final TextEditingController nameController;
  final TextEditingController genderController;
  final TextEditingController ageController;
  final TextEditingController weightController;
  final TextEditingController heightController;
  const FitnessInfoPage({
    super.key,
    required this.onContinue,
    required this.nameController,
    required this.genderController,
    required this.ageController,
    required this.weightController,
    required this.heightController,
  });

  @override
  State<FitnessInfoPage> createState() => _FitnessInfoPageState();
}

class _FitnessInfoPageState extends State<FitnessInfoPage> {
  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Text('Getting started', style: AppText.bodyLarge),
          Gap(12),
          Text(
            "We would like to know more about you to set things right for you.",
            style: AppText.smallText,
            textAlign: TextAlign.center,
          ),
          Gap(45),
          FitnessInfoTextField(
            controller: widget.nameController,
            hintText: "Jerry",
            title: "Your name",
          ),
          Gap(16),
          FitnessInfoTextField(
            controller: widget.genderController,
            hintText: 'Male',
            title: 'Your gender',
          ),
          Gap(16),
          FitnessInfoTextField(
            controller: widget.ageController,
            hintText: "23",
            title: 'Your age',
          ),
          Gap(16),
          FitnessInfoTextField(
            controller: widget.weightController,
            hintText: "63",
            title: 'Your weight (kg)',
          ),
          Gap(16),
          FitnessInfoTextField(
            controller: widget.heightController,
            hintText: "1'6",
            title: 'Your height (ft)',
          ),
          Gap(45),
          AppPrimaryButton(
            onTap: widget.onContinue,
            child: Text("Continue", style: AppText.buttonText),
          ),
        ],
      ),
    );
  }
}
