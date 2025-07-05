import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/features/onboarding/blocs/onboarding_bloc/onboarding_bloc.dart';

class CoachSpecialtyPage extends StatefulWidget {
  const CoachSpecialtyPage({super.key});

  @override
  State<CoachSpecialtyPage> createState() => _FitnessGoalPageState();
}

class _FitnessGoalPageState extends State<CoachSpecialtyPage> {
  OnboardingBloc get onboardingBloc => context.read<OnboardingBloc>();

  final List<String> _purposes = [
    'Weight gain',
    'Weight loss',
    'Improve physical health',
    'Improve physique',
    'Reducing stress',
    'Improving mood',
    'Sleep tracking',
    'Progress tracking',
    'Workout consistency',
    'Nutrition planning',
    'Increasing motivation',
    'Accountability',
  ];

  late final List<String> _selectedPurposes;

  @override
  void initState() {
    super.initState();
    _selectedPurposes = onboardingBloc.state.fitnessGoal;
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      child: Column(
        children: [
          Text("What’s your specialty?", style: AppText.bodyLarge),
          Gap(12),
          Text(
            "Choose your coaching specialties so we can match you with the right trainers.\nSelect all that apply.",
            style: AppText.smallText,
            textAlign: TextAlign.center,
          ),
          Gap(49),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 5),
            child: Wrap(
              spacing: 10,
              runSpacing: 0,
              children:
                  _purposes.map((purpose) {
                    return FilterChip(
                      onSelected: (value) {
                        setState(() {
                          if (value) {
                            _selectedPurposes.add(purpose);
                          } else {
                            _selectedPurposes.remove(purpose);
                          }
                        });
                      },

                      checkmarkColor: Colors.white,
                      label: Text(
                        purpose,
                        style: AppText.tinyText.copyWith(
                          color:
                              _selectedPurposes.contains(purpose)
                                  ? Colors.white
                                  : Color(0xff4B5563),
                        ),
                      ),

                      backgroundColor: Color(0xffE7F2FE),
                      selectedColor: AppColors.primaryColor,
                      side: BorderSide.none,
                      selected: _selectedPurposes.contains(purpose),
                      padding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    );
                  }).toList(),
            ),
          ),
          Gap(45),
          AppPrimaryButton(
            onTap: () {
              onboardingBloc.addSpecialty(specialty: _selectedPurposes);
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
              style: AppText.bodyBase.copyWith(color: AppColors.primaryColor),
            ),
          ),

          Gap(20),
        ],
      ),
    );
  }
}
