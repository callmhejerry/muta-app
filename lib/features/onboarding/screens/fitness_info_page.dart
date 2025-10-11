import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/height_input_formatter.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/features/onboarding/blocs/onboarding_bloc/onboarding_bloc.dart';
import 'package:muta_app/features/onboarding/screens/widgets/fitness_info_text_field.dart';

class FitnessInfoPage extends StatefulWidget {
  const FitnessInfoPage({super.key});

  @override
  State<FitnessInfoPage> createState() => _FitnessInfoPageState();
}

class _FitnessInfoPageState extends State<FitnessInfoPage> {
  late final TextEditingController nameController;
  late final TextEditingController genderController;
  late final TextEditingController ageController;
  late final TextEditingController weightController;
  late final TextEditingController heightController;

  OnboardingBloc get onboardingBloc => context.read<OnboardingBloc>();

  @override
  void initState() {
    super.initState();
    final state = onboardingBloc.state;
    nameController = TextEditingController(text: onboardingBloc.state.name);
    genderController = TextEditingController(text: state.gender);
    ageController = TextEditingController(text: state.age?.toString());
    weightController = TextEditingController(text: state.weight?.toString());
    heightController = TextEditingController(text: state.height?.toString());
  }

  @override
  void dispose() {
    nameController.dispose();
    genderController.dispose();
    ageController.dispose();
    weightController.dispose();
    heightController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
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
            controller: nameController,
            hintText: "Jerry Doe",
            isOptional: false,
            title: "Your Full Name*",
          ),
          Gap(16),
          FitnessInfoTextField(
            controller: genderController,
            hintText: 'Male',
            isOptional: false,
            title: 'Your Gender*',
          ),
          Gap(16),
          FitnessInfoTextField(
            controller: ageController,
            hintText: "23",
            title: 'Your Age*',
            isOptional: false,
          ),
          Gap(16),
          FitnessInfoTextField(
            controller: weightController,
            hintText: "63",
            title: 'Your weight (kg)',
            isOptional: true,
            keyboardType: TextInputType.numberWithOptions(decimal: true),
          ),
          Gap(16),
          FitnessInfoTextField(
            controller: heightController,
            hintText: "e.g 6'1",
            title: 'Your height (ft)',
            inputFormatters: [SmartHeightInputFormatter()],
            isOptional: true,
          ),
          Gap(25),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 4,
            children: [
              Icon(Icons.info_outline, color: AppColors.neutrals, size: 16),
              Expanded(
                child: Text(
                  'Please note that for a more personalized experience, we recommended that you add your weight and height. This information will help us generate tailored fitness plans and content.',
                  style: TextStyle(
                    fontSize: 12,
                    fontStyle: FontStyle.italic,
                    color: AppColors.neutrals,
                    fontFamily: 'Inter',
                  ),
                ),
              ),
            ],
          ),
          Gap(35),
          AppPrimaryButton(
            onTap: () {
              onboardingBloc.addFitnessInfo(
                name: nameController.text,
                gender: genderController.text,
                age: int.tryParse(ageController.text),
                height: heightController.text,
                weight: double.tryParse(weightController.text),
              );
            },
            child: Text("Continue", style: AppText.buttonText),
          ),
          Gap(35),
        ],
      ),
    );
  }
}
