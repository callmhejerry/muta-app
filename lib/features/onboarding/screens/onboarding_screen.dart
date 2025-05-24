import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/features/authentication/screens/welcome_screen.dart';
import 'package:muta_app/features/onboarding/model/onboarding_content_entity.dart';
import 'package:muta_app/features/onboarding/view_model/onboarding_view_model.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingScreen extends StatefulWidget {
  static const name = 'onboarding';
  static const path = '/onboarding';
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final onboardingContents = <OnboardingContentEntity>[
    OnboardingContentEntity(
      assetImage: "assets/svgs/onboarding_1.svg",
      content:
          "Track your weight, log progress, and unlock personalized health tips that fit your lifestyle.",
      title: "Take Charge of Your Fitness Journey",
    ),
    OnboardingContentEntity(
      assetImage: "assets/svgs/onboarding_2.svg",
      content:
          "From BMI to hydration reminders — get intelligent guidance based on your body and habits.",
      title: "Smarter Health Insights",
    ),
    OnboardingContentEntity(
      assetImage: "assets/svgs/onboarding_3.svg",
      content:
          "Access personalized workout plans and nutrition tips directly from top-tier fitness coaches.",
      title: "Connect with Real Coaches",
    ),
    OnboardingContentEntity(
      assetImage: "assets/svgs/onboarding_4.svg",
      content:
          "Ask questions, share progress, and stay motivated in the MUTA world chat forum.",
      title: "Global Fitness Community",
    ),
    OnboardingContentEntity(
      assetImage: "assets/svgs/onboarding_5.svg",
      content:
          "Browse top-quality gear that fits your fitness lifestyle — delivered straight to your door.",
      title: "Shop Fitness Essentials",
    ),
  ];

  int pageIndex = 0;
  late final PageController pageController;

  @override
  void initState() {
    super.initState();
    pageController = PageController();
    OnboardingViewModel.setFirstTimeUser(false);
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            children: [
              Gap(24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SvgPicture.asset('assets/logo/app_logo.svg'),
                  TextButton(
                    onPressed: () {
                      context.goNamed(WelcomeScreen.name);
                    },
                    child: Text(
                      "SKIP",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
              Gap(90),
              Expanded(
                child: PageView.builder(
                  onPageChanged: (value) {
                    pageIndex = value;
                  },
                  controller: pageController,
                  itemCount: onboardingContents.length,
                  itemBuilder: (context, index) {
                    return OnboardingPage(content: onboardingContents[index]);
                  },
                ),
              ),
              Gap(100),
              SmoothPageIndicator(
                controller: pageController,
                count: onboardingContents.length,
                effect: WormEffect(
                  dotColor: Color(0xffD9D9D9),
                  dotHeight: 9,
                  dotWidth: 9,
                  type: WormType.normal,
                  activeDotColor: AppColors.primaryColor,
                ),
              ),
              Gap(50),
              ListenableBuilder(
                listenable: pageController,
                builder: (context, child) {
                  if (pageIndex > 0) {
                    return Row(
                      spacing: 26,
                      children: [
                        Expanded(
                          child: AppSecondaryButton(
                            child: Text(
                              'Previous',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 16,
                                color: AppColors.primaryColor,
                              ),
                            ),
                            onTap: () {
                              pageController.previousPage(
                                duration: Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                              );
                            },
                          ),
                        ),
                        Expanded(
                          child: AppPrimaryButton(
                            child: Text(
                              'Next',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 16,
                                color: AppColors.brandWhite,
                              ),
                            ),
                            onTap: () {
                              if (pageController.page ==
                                  onboardingContents.length - 1) {
                                context.goNamed(WelcomeScreen.name);
                              } else {
                                pageController.nextPage(
                                  duration: Duration(milliseconds: 300),
                                  curve: Curves.easeInOut,
                                );
                              }
                            },
                          ),
                        ),
                      ],
                    );
                  }
                  return AppPrimaryButton(
                    child: Text(
                      'Next',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                        color: AppColors.brandWhite,
                      ),
                    ),
                    onTap: () {
                      pageController.nextPage(
                        duration: Duration(milliseconds: 300),
                        curve: Curves.easeOut,
                      );
                    },
                  );
                },
              ),
              Gap(17),
            ],
          ),
        ),
      ),
    );
  }
}

class OnboardingPage extends StatelessWidget {
  final OnboardingContentEntity content;
  const OnboardingPage({super.key, required this.content});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          content.title,
          style: AppText.bodyLarge.copyWith(
            color: AppColors.brandBlack,
            fontWeight: FontWeight.bold,
          ),
        ),
        Gap(23),
        Text(
          content.content,
          textAlign: TextAlign.center,
          style: AppText.smallText,
        ),
        Gap(61),
        Expanded(child: SvgPicture.asset(content.assetImage)),
      ],
    );
  }
}
