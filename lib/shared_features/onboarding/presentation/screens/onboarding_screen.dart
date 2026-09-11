import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/shared_features/onboarding/model/onboarding_content_entity.dart';
import 'package:muta_app/shared_features/onboarding/view_model/onboarding_view_model.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import 'package:muta_app/shared_features/authentication/presentation/auth_routes.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final onboardingContents = <OnboardingContentEntity>[
    OnboardingContentEntity(
      assetImage: "assets/images/onboarding_1.png",
      content:
          "Track your weight, log progress, and unlock personalized health tips that fit your lifestyle.",
      title: "Take Charge of Your Fitness Journey",
    ),
    OnboardingContentEntity(
      assetImage: "assets/images/onboarding_2.png",
      content:
          "From BMI to hydration reminders — get intelligent guidance based on your body and habits.",
      title: "Smarter Health Insights",
    ),
    OnboardingContentEntity(
      assetImage: "assets/images/onboarding_3.png",
      content:
          "Access personalized workout plans and nutrition tips directly from top-tier fitness coaches.",
      title: "Connect with Real Coaches",
    ),
    OnboardingContentEntity(
      assetImage: "assets/images/onboarding_4.png",
      content:
          "Ask questions, share progress, and stay motivated in the MUTA world chat forum.",
      title: "Global Fitness Community",
    ),
    OnboardingContentEntity(
      assetImage: "assets/images/onboarding_5.jpg",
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
  void didChangeDependencies() {
    super.didChangeDependencies();
    for (var page in onboardingContents) {
      precacheImage(AssetImage(page.assetImage), context);
    }
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView.builder(
        onPageChanged: (value) {
          pageIndex = value;
        },
        controller: pageController,
        itemCount: onboardingContents.length,
        itemBuilder: (context, index) {
          return Stack(
            children: [
              Positioned.fill(
                child: Image.asset(
                  onboardingContents[index].assetImage,
                  alignment: switch (index) {
                    0 => Alignment(0.3, 0),
                    2 => Alignment(-0.63, 0),
                    _ => Alignment.center,
                  },
                  fit: BoxFit.cover,
                ),
              ),
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        offset: Offset(0, 4),
                        blurRadius: 4,
                        color: Colors.black.withValues(alpha: .25),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: ClipRRect(
                  child: SizedBox(
                    height: MediaQuery.heightOf(context) * 0.3,
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Color(0xffD9D9D9).withValues(alpha: 0),
                              Color(0xff737373).withValues(alpha: .05),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Column(
                    children: [
                      Gap(24),
                      ListenableBuilder(
                        listenable: pageController,
                        builder: (context, child) {
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Visibility.maintain(
                                visible: pageIndex > 0,
                                child: IconButton(
                                  onPressed: () {
                                    if (pageIndex > 0) {
                                      pageController.previousPage(
                                        duration: Duration(milliseconds: 200),
                                        curve: Curves.easeOut,
                                      );
                                    }
                                  },
                                  icon: Icon(
                                    Icons.arrow_back,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                              SvgPicture.asset('assets/logo/app_logo.svg'),
                              Visibility.maintain(
                                visible: false,
                                child: IconButton(
                                  onPressed: () {},
                                  icon: Icon(
                                    Icons.arrow_forward,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                      Gap(90),
                      Expanded(
                        child: OnboardingPage(
                          content: onboardingContents[index],
                        ),
                      ),
                      Gap(65),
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
                      Gap(44),
                      ListenableBuilder(
                        listenable: pageController,
                        builder: (context, child) {
                          if (pageIndex > 0) {
                            return Row(
                              spacing: 26,
                              children: [
                                // Expanded(
                                //   child: AppGrayButton(
                                //     child: Text(
                                //       'Previous',
                                //       style: TextStyle(
                                //         fontWeight: FontWeight.w700,
                                //         fontSize: 16,
                                //         color: Colors.white,
                                //       ),
                                //     ),
                                //     onTap: () {
                                //       pageController.previousPage(
                                //         duration: Duration(milliseconds: 300),
                                //         curve: Curves.easeInOut,
                                //       );
                                //     },
                                //   ),
                                // ),
                                Expanded(
                                  child: AppPrimaryButton(
                                    child: Text(
                                      'Continue',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                        fontSize: 16,
                                        color: AppColors.brandWhite,
                                      ),
                                    ),
                                    onTap: () {
                                      if (pageController.page ==
                                          onboardingContents.length - 1) {
                                        const WelcomeRoute().go(context);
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
                              'Continue',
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
            ],
          );
        },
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
        Spacer(),
        Text(
          content.title,
          style: AppText.bodyLarge.copyWith(
            color: AppColors.brandWhite,
            fontWeight: FontWeight.bold,
          ),
        ),
        Gap(23),
        Text(
          content.content,
          textAlign: TextAlign.center,
          style: AppText.bodyBase.copyWith(color: AppColors.brandWhite),
        ),
      ],
    );
  }
}
