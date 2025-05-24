import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/features/onboarding/screens/getting_things_ready_screen.dart';

class GettingStartedScreen extends StatefulWidget {
  static const name = 'getting-started';
  static const path = '/getting-started';
  const GettingStartedScreen({super.key});

  @override
  State<GettingStartedScreen> createState() => _GettingStartedScreenState();
}

class _GettingStartedScreenState extends State<GettingStartedScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _genderController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _weightController = TextEditingController();
  final TextEditingController _heightController = TextEditingController();
  int currentIndex = 0;
  late final List<Widget> pages;

  @override
  void initState() {
    super.initState();
    pages = <Widget>[
      FitnessInfoPage(
        onContinue: _continue,
        ageController: _ageController,
        genderController: _genderController,
        heightController: _heightController,
        nameController: _nameController,
        weightController: _weightController,
      ),
      FitnessGoalPage(
        onPrevious: () {
          setState(() {
            assert(currentIndex > 0);
            currentIndex -= 1;
          });
        },
      ),
    ];
  }

  void _continue() {
    setState(() {
      assert(currentIndex < pages.length - 1);
      currentIndex += 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            children: [
              Gap(23),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 5,
                      decoration: BoxDecoration(
                        color:
                            currentIndex == 0
                                ? AppColors.primaryColor
                                : Color(0xffB9D8FC),
                        borderRadius: BorderRadius.circular(50),
                      ),
                    ),
                  ),
                  Gap(10),
                  Expanded(
                    child: Container(
                      height: 5,
                      decoration: BoxDecoration(
                        color:
                            currentIndex == 0
                                ? Color(0xffB9D8FC)
                                : AppColors.primaryColor,
                        borderRadius: BorderRadius.circular(50),
                      ),
                    ),
                  ),
                ],
              ),
              Gap(24),
              Text(
                "${currentIndex + 1} of ${pages.length}",
                style: TextStyle(
                  color: Color(0xff9CA3AF),
                  fontWeight: FontWeight.w500,
                ),
              ),
              Gap(35),
              Expanded(child: pages[currentIndex]),
            ],
          ),
        ),
      ),
    );
  }
}

class FitnessGoalPage extends StatefulWidget {
  final VoidCallback? onPrevious;
  const FitnessGoalPage({super.key, this.onPrevious});

  @override
  State<FitnessGoalPage> createState() => _FitnessGoalPageState();
}

class _FitnessGoalPageState extends State<FitnessGoalPage> {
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

  final List<String> _selectedPurposes = [];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text("What’s your main goal?", style: AppText.bodyLarge),
        Gap(12),
        Text(
          "Choose the area(s) you want to focus on first. Select all that apply.",
          style: AppText.smallText,
          textAlign: TextAlign.center,
        ),
        Gap(49),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 5),
          child: Wrap(
            spacing: 20,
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
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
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
            context.pushNamed(GettingThingsReadyScreen.name);
          },
          child: Text("Finish", style: AppText.buttonText),
        ),
        Gap(20),
        TextButton(
          onPressed: () {
            if (widget.onPrevious != null) {
              widget.onPrevious!();
            }
          },
          child: Text(
            'Previous',
            style: AppText.bodyBase.copyWith(color: AppColors.primaryColor),
          ),
        ),
      ],
    );
  }
}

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

class FitnessInfoTextField extends StatelessWidget {
  final TextEditingController controller;
  final String title;
  final String hintText;
  const FitnessInfoTextField({
    super.key,
    required this.controller,
    required this.hintText,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 20),
      height: 61,
      decoration: BoxDecoration(
        color: Color(0xffE7F2FE),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Text(
            title,
            style: AppText.bodyBase.copyWith(color: Color(0xff4B5563)),
          ),
          Expanded(
            child: TextField(
              controller: controller,
              textAlign: TextAlign.right,
              style: AppText.bodyLarge.copyWith(color: Colors.black),

              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: hintText,
                hintTextDirection: TextDirection.rtl,

                hintStyle: AppText.bodyLarge.copyWith(
                  color: Colors.black.withValues(alpha: .16),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
