import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/features/subscription/presentation/screens/muta_features_screens.dart';

class PremuimNoticeScreen extends StatelessWidget {
  static const name = 'premuim-notice';
  static const path = '/premuim-notice';
  const PremuimNoticeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: SizedBox(
              height: 307,
              width: double.infinity,
              child: Stack(
                children: [
                  Positioned.fill(
                    left: 0,
                    right: 0,
                    child: Image.asset(
                      'assets/images/premium.jpg',
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          end: Alignment.bottomCenter,
                          begin: Alignment.topCenter,
                          stops: [0, 0.9],
                          colors: [
                            Colors.black.withValues(alpha: 0),
                            Colors.white,
                          ],
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 23,
                    left: 20,
                    right: 20,
                    child: SafeArea(
                      bottom: false,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Stack(
                            clipBehavior: Clip.none,
                            children: [
                              SvgPicture.asset(
                                'assets/logo/app_logo.svg',
                                colorFilter: ColorFilter.mode(
                                  Colors.white,
                                  BlendMode.srcIn,
                                ),
                              ),
                              Positioned(
                                bottom: -10,
                                right: -5,
                                child: Icon(
                                  Icons.star,
                                  color: Color(0xffFF6B35),
                                ),
                              ),
                            ],
                          ),
                          InkWell(
                            onTap: () {
                              context.pop();
                            },
                            child: Icon(Icons.close, color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 14,
                children: [
                  Text(
                    'Unlock Premium Coaching & Features',
                    style: AppText.bodyLarge,
                  ),
                  Text(
                    "Get serious with 1-on-1 coaching, advanced plans, and deeper insights.",
                    style: AppText.smallText.copyWith(
                      fontWeight: FontWeight.normal,
                      color: AppColors.neutrals,
                    ),
                  ),

                  Row(
                    spacing: 10,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Color(0xffFF6B35),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Text(
                          'Premium Features',
                          style: AppText.tinyText.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Divider(color: Color(0xff9CA3AF), height: 0),
                      ),
                    ],
                  ),

                  Column(
                    spacing: 16,
                    children:
                        [
                          "Get access to certified fitness coaches who guide your journey.",
                          "Search and filter coaches by goal, style, and experience.",
                          "Ask questions, get motivation, and stay accountable via chat.",
                          "Schedule calls with your coach for real-time support and feedback.",
                          "Get deeper insights with expanded tracking and visual charts.",
                        ].map((content) {
                          return Row(
                            spacing: 8,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(Icons.check, color: Color(0xffFF6B35)),
                              Expanded(
                                child: Text(content, style: AppText.smallText),
                              ),
                            ],
                          );
                        }).toList(),
                  ),
                ],
              ),
            ),
          ),

          SliverGap(35),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: AppPremiumButton(
                child: Text(
                  'Upgrade to MutaFit Premium',
                  style: AppText.buttonText,
                ),
                onTap: () {
                  context.pushNamed(MutaFeaturesScreens.name);
                },
              ),
            ),
          ),
          SliverGap(17),
        ],
      ),
    );
  }
}
