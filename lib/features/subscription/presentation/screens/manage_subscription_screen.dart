import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/core/widgets/app_text_field.dart';
import 'package:muta_app/features/subscription/entities/subscription_category_entity.dart';
import 'package:muta_app/features/subscription/presentation/widgets/show_cancel_subscription_modal.dart';

import '../widgets/subscription_plan_card_widget.dart';

class ManageSubscriptionScreen extends StatelessWidget {
  static const name = 'manage-subscription-screen';
  static const path = 'manage-subscription';
  const ManageSubscriptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Manage Subscription'), centerTitle: false),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            Text(
              "You are currently subscribed to MutaFit Monthly Premium Plan",
              textAlign: TextAlign.center,
              style: AppText.bodyBase.copyWith(fontWeight: FontWeight.w600),
            ),
            Gap(10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Subscription status: ",
                  style: AppText.bodyBase.copyWith(
                    color: AppColors.neutrals,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  "Active",
                  style: TextStyle(
                    color: Color(0xff00C49A),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            Gap(20),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),
                border: Border.all(color: Color(0xff1064C4)),
              ),

              child: Text(
                "Subscription started: June 1, 2025",
                style: AppText.tinyText.copyWith(color: Color(0xff1064C4)),
              ),
            ),
            Gap(39),
            SubscriptionPlanCategoryWidget(
              categoryEntity: SubscriptionCategoryEntity.monthSample,
              isSelected: true,
              onSelect: () {},
            ),
            Gap(30),
            AppPremiumButton(
              child: Text("Cancel Subscription", style: AppText.buttonText),
              onTap: () async {
                final hasCancelled = await showCancelSubscriptionModal(
                  context: context,
                  onCancel: () {},
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
