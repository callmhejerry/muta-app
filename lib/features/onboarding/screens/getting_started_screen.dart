import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/features/onboarding/screens/fitness_goal_page.dart';
import 'package:muta_app/features/onboarding/screens/fitness_info_page.dart';
import 'package:muta_app/features/onboarding/screens/fitness_level_page.dart';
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
        onContinue: _continue,
        onPrevious: () {
          setState(() {
            assert(currentIndex > 0);
            currentIndex -= 1;
          });
        },
      ),
      FitnessLevelPage(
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
                spacing: 10,
                children: List.generate(pages.length, (index) {
                  return Expanded(
                    child: Container(
                      height: 5,
                      decoration: BoxDecoration(
                        color:
                            currentIndex == index
                                ? AppColors.primaryColor
                                : Color(0xffB9D8FC),
                        borderRadius: BorderRadius.circular(50),
                      ),
                    ),
                  );
                }),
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
