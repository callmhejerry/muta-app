import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/features/subscription/entities/subscription_category_entity.dart';
import 'package:muta_app/features/subscription/entities/subscription_plan_entity.dart';
import 'package:muta_app/features/subscription/presentation/screens/gift_subscription_screen.dart';

class MutaFeaturesScreens extends StatelessWidget {
  static const name = 'muta-features';
  static const path = 'muta-features';

  final SubscriptionPlanEntity subscriptionPlanEntity;
  const MutaFeaturesScreens({super.key, required this.subscriptionPlanEntity});

  @override
  Widget build(BuildContext context) {
    int count = 0;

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
              if (subscriptionPlanEntity.categories.isNotEmpty)
                StatefulBuilder(
                  builder: (context, setState) {
                    return SubscriptionPlanCategoryWidget(
                      onSwitch: () {
                        setState(() {
                          count++;
                        });
                      },
                      categoryEntity:
                          subscriptionPlanEntity.categories[count %
                              subscriptionPlanEntity.categories.length],
                    );
                  },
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

class SubscriptionPlanCategoryWidget extends StatelessWidget {
  final VoidCallback onSwitch;
  final SubscriptionCategoryEntity categoryEntity;
  const SubscriptionPlanCategoryWidget({
    super.key,
    required this.categoryEntity,
    required this.onSwitch,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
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
              InkWell(
                onTap: onSwitch,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 11, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.accent,
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Text(
                    switch (categoryEntity.durationType) {
                      SubscriptionCategoryDurationType.annual => "Yearly Plan",
                      SubscriptionCategoryDurationType.monthly =>
                        'Monthly Plan',
                    },
                    style: AppText.tinyText.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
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
                categoryEntity.benefits.map((content) {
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
            switch (categoryEntity.durationType) {
              SubscriptionCategoryDurationType.annual =>
                '₦${categoryEntity.amount}/year',
              SubscriptionCategoryDurationType.monthly =>
                '₦${categoryEntity.amount}/month',
            },
            style: TextStyle(
              fontSize: 22,
              color: AppColors.accent,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
