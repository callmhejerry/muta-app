import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/features/subscription/presentation/screens/gift_subscription_screen.dart';

class MutaFeaturesScreens extends StatelessWidget {
  static const name = 'muta-features';
  static const path = 'muta-features';
  const MutaFeaturesScreens({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            context.pop();
          },
          icon: Icon(Icons.arrow_back),
        ),
        title: Text('Unlock MutaFit Premium'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              Gap(40),
              Text(
                'Upgrade to enjoy all features',
                style: AppText.bodyBase.copyWith(fontWeight: FontWeight.w600),
              ),
              Gap(10),
              Text(
                'Take your fitness journey to the next level with expert coaching and deeper insights.',
                textAlign: TextAlign.center,
                style: AppText.smallText.copyWith(color: AppColors.neutrals),
              ),
              Gap(50),

              Container(
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 27),
                decoration: BoxDecoration(
                  color: AppColors.accent.withValues(alpha: .10),
                  border: Border.all(color: AppColors.accent),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SvgPicture.asset('assets/svgs/month.svg'),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 11,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.accent,
                            borderRadius: BorderRadius.circular(50),
                          ),
                          child: Text(
                            'Monthly plan',
                            style: AppText.tinyText.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Gap(25),
                    Text(
                      'MUTAFIT PREMIUM',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 17,
                        color: AppColors.accent,
                      ),
                    ),
                    Gap(16),
                    Column(
                      spacing: 8,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children:
                          [
                            '1-on-1 access to certified coaches',
                            'Audio & video coaching calls',
                            'Personalized meal & workout plans',
                            'Coach-curated challenges',
                          ].map((content) {
                            return Row(
                              spacing: 7,
                              children: [
                                SvgPicture.asset('assets/svgs/tick.svg'),
                                Text(
                                  content,
                                  style: AppText.tinyText.copyWith(
                                    color: Color(0xff333333),
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            );
                          }).toList(),
                    ),
                    Gap(50),
                    Text(
                      '₦3,500/month',
                      style: TextStyle(
                        fontSize: 22,
                        color: AppColors.accent,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              Gap(50),
              Text(
                'You can opt out of your subscription any time you wish',
                style: AppText.tinyText,
              ),
              Gap(43),
              AppPremiumButton(
                child: Text('Proceed to pay', style: AppText.buttonText),
                onTap: () {},
              ),
              Gap(27),
              InkWell(
                onTap: () {
                  context.pushNamed(GiftSubscriptionScreen.name);
                },
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 38, vertical: 10),
                  child: FittedBox(
                    child: Text(
                      'Gift Subscription to MutaFit User',
                      style: TextStyle(
                        color: AppColors.accent,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ),
              ),
              Gap(20),
            ],
          ),
        ),
      ),
    );
  }
}
