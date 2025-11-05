import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/features/subscription/bloc/payment_subscription_bloc/payment_subscription_bloc.dart';
import 'package:muta_app/features/subscription/entities/subscription_category_entity.dart';
import 'package:muta_app/features/subscription/entities/subscription_plan_entity.dart';
import 'package:muta_app/features/subscription/presentation/screens/gift_subscription_screen.dart';
import 'package:muta_app/features/subscription/presentation/screens/select_coach_screen.dart';
import 'package:muta_app/features/subscription/presentation/widgets/subscription_plan_card_widget.dart';
import 'package:provider/provider.dart';

class MutaFeaturesScreens extends StatefulWidget {
  static const name = 'muta-features';
  static const path = 'muta-features';

  final SubscriptionPlanEntity subscriptionPlanEntity;
  const MutaFeaturesScreens({super.key, required this.subscriptionPlanEntity});

  @override
  State<MutaFeaturesScreens> createState() => _MutaFeaturesScreensState();
}

class _MutaFeaturesScreensState extends State<MutaFeaturesScreens> {
  late final ValueNotifier<SubscriptionCategoryEntity?>
  selectedSubcriptionCategory;
  @override
  void initState() {
    super.initState();
    selectedSubcriptionCategory = ValueNotifier(
      widget.subscriptionPlanEntity.categories.firstOrNull,
    );

    if (widget.subscriptionPlanEntity.categories.isNotEmpty) {
      context.read<PaymentSubscriptionBloc>().selectSubscriptionCategory(
        category: widget.subscriptionPlanEntity.categories.first,
        plan: widget.subscriptionPlanEntity,
      );
    }
  }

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
              if (widget.subscriptionPlanEntity.categories.isNotEmpty)
                ValueListenableBuilder(
                  valueListenable: selectedSubcriptionCategory,
                  builder: (context, value, _) {
                    return Column(
                      spacing: 10,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children:
                          widget.subscriptionPlanEntity.categories.map((
                            subscriptionPlanCategory,
                          ) {
                            return SubscriptionPlanCategoryWidget(
                              categoryEntity: subscriptionPlanCategory,
                              isSelected:
                                  value?.id == subscriptionPlanCategory.id,
                              onSelect: () {
                                selectedSubcriptionCategory.value =
                                    subscriptionPlanCategory;
                                context
                                    .read<PaymentSubscriptionBloc>()
                                    .selectSubscriptionCategory(
                                      category: subscriptionPlanCategory,
                                      plan: widget.subscriptionPlanEntity,
                                    );
                              },
                            );
                          }).toList(),
                    );
                  },
                ),
              Gap(50),
              Text(
                'You can opt out of your subscription any time you wish',
                style: AppText.tinyText,
                textAlign: TextAlign.center,
              ),
              Gap(43),
              AppPremiumButton(
                child: Text('Proceed to pay', style: AppText.buttonText),
                onTap: () {
                  context.pushNamed(SelectCoachScreen.name);
                },
              ),
              Gap(27),
              // InkWell(
              //   onTap: () {
              //     context.pushNamed(GiftSubscriptionScreen.name);
              //   },
              //   child: Padding(
              //     padding: EdgeInsets.symmetric(horizontal: 38, vertical: 10),
              //     child: FittedBox(
              //       child: Text(
              //         'Gift Subscription to MutaFit User',
              //         style: TextStyle(
              //           color: AppColors.accent,
              //           fontWeight: FontWeight.bold,
              //           fontSize: 18,
              //         ),
              //       ),
              //     ),
              //   ),
              // ),
              // Gap(20),
            ],
          ),
        ),
      ),
    );
  }
}
