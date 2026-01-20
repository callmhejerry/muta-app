import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/features/onboarding/blocs/onboarding_bloc/onboarding_bloc.dart';
import 'package:muta_app/features/onboarding/blocs/onboarding_bloc/onboarding_state.dart';
import 'package:muta_app/features/onboarding/presentation/screens/coach_info_page.dart';
import 'package:muta_app/features/onboarding/presentation/screens/coach_specialty_page.dart';
import 'package:muta_app/features/onboarding/presentation/screens/fitness_goal_page.dart';
import 'package:muta_app/features/onboarding/presentation/screens/fitness_info_page.dart';
import 'package:muta_app/features/onboarding/presentation/screens/fitness_level_page.dart';

class GettingStartedScreen extends StatefulWidget {
  static const name = 'getting-started';
  static const path = '/getting-started';
  const GettingStartedScreen({super.key});

  @override
  State<GettingStartedScreen> createState() => _GettingStartedScreenState();
}

class _GettingStartedScreenState extends State<GettingStartedScreen> {
  late final List<Widget> pages;

  @override
  void initState() {
    super.initState();
    if (AppConfig.userType == UserType.user) {
      pages = <Widget>[
        FitnessInfoPage(),
        FitnessGoalPage(),
        FitnessLevelPage(),
      ];
    } else {
      pages = <Widget>[CoachInfoPage(), CoachSpecialtyPage()];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: BlocBuilder<OnboardingBloc, OnboardingBlocState>(
            builder: (context, state) {
              return Column(
                children: [
                  Gap(23),
                  Row(
                    spacing: 10,
                    children: List.generate(pages.length, (index) {
                      return Expanded(
                        child: Container(
                          height: 5,
                          decoration: BoxDecoration(
                            color: state.currentPageIndex == index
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
                    "${state.currentPageIndex + 1} of ${pages.length}",
                    style: TextStyle(
                      color: Color(0xff9CA3AF),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Gap(35),
                  Expanded(child: pages[state.currentPageIndex]),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
