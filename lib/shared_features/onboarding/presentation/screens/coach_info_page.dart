import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/nigerian_states.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/shared_features/onboarding/blocs/onboarding_bloc/onboarding_bloc.dart';
import 'package:muta_app/shared_features/onboarding/presentation/screens/widgets/fitness_info_text_field.dart';

class CoachInfoPage extends StatefulWidget {
  const CoachInfoPage({super.key});

  @override
  State<CoachInfoPage> createState() => _CoachInfoPageState();
}

class _CoachInfoPageState extends State<CoachInfoPage> {
  late final TextEditingController nameController;
  late final TextEditingController yearsOfExperienceController;
  String? location;
  String? gender;

  OnboardingBloc get onboardingBloc => context.read<OnboardingBloc>();

  @override
  void initState() {
    super.initState();
    final state = onboardingBloc.state;
    nameController = TextEditingController(text: onboardingBloc.state.name);
    yearsOfExperienceController = TextEditingController(
      text: state.yearsOfExperience?.toString(),
    );
    location = state.location;
  }

  @override
  void dispose() {
    nameController.dispose();
    yearsOfExperienceController.dispose();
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
            hintText: "Your Full Name*",
            isOptional: false,
            title: "Your Full Name*",
          ),
          Gap(16),
          FitnessInfoDropDownField(
            items: ["Male", 'Female'],
            onSelected: (value) {
              gender = value;
            },
            value: gender,
            hintText: 'Male',
            isOptional: false,
            title: 'Your Gender*',
          ),
          Gap(16),
          FitnessInfoTextField(
            controller: yearsOfExperienceController,
            hintText: 'Years of experience*',
            title: 'Years of experience*',
            isOptional: false,
            keyboardType: TextInputType.number,
          ),
          Gap(16),
          FitnessInfoDropDownField(
            items: nigeriaStates,
            hintText: "Awka",
            value: location,
            title: 'Your location',
            isOptional: false,
            onSelected: (value) {
              location = value;
            },
          ),

          Gap(35),
          AppPrimaryButton(
            onTap: () {
              onboardingBloc.addCoachInfo(
                name: nameController.text,
                gender: gender,
                yearsOfExperience: int.tryParse(
                  yearsOfExperienceController.text,
                ),
                location: location,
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
