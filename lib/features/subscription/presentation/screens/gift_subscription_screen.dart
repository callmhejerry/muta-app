import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/form_validation_mixin.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/core/widgets/app_text_field.dart';

import 'package:muta_app/features/subscription/presentation/screens/select_plan_screen.dart';

import 'redeem_subscription_screen.dart';

class GiftSubscriptionScreen extends StatefulWidget {
  static const name = 'gift-subscription';
  static const path = '/gift-subcription';
  const GiftSubscriptionScreen({super.key});

  @override
  State<GiftSubscriptionScreen> createState() => _GiftSubscriptionScreenState();
}

class _GiftSubscriptionScreenState extends State<GiftSubscriptionScreen>
    with FormValidationMixin {
  TextEditingController emailOrPhoneController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController firstNameController = TextEditingController();
  TextEditingController customMessageController = TextEditingController();

  @override
  void dispose() {
    emailOrPhoneController.dispose();
    customMessageController.dispose();
    phoneController.dispose();
    firstNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Gift Fit'),
        actions: [
          TextButton(
            onPressed: () {
              context.pushNamed(RedeemSubscriptionScreen.name);
            },
            child: Text("Redeem"),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Gap(40),
            Align(
              child: Text(
                'Gift subscription for a friend or family',
                style: AppText.bodyLarge,
              ),
            ),
            Gap(16),
            Align(
              child: Text(
                'Pay for MutaFit Premium for a friend or relative',
                style: AppText.smallText,
              ),
            ),
            Gap(50),

            AppTextField(
              title: Text(
                "Recipient’s email or phone number",
                style: AppText.smallText,
              ),
              controller: emailOrPhoneController,
              hintText: 'Enter email or phone number',
              prefixIcon: SvgPicture.asset(
                'assets/svgs/mail.svg',
                fit: BoxFit.scaleDown,
              ),
            ),
            Gap(20),
            AppTextField(
              title: Text(
                "Custom message to recipient (optional)",
                style: AppText.smallText,
              ),
              controller: customMessageController,
              hintText: 'Write a message... ',
              minlines: 5,
              maxlines: 5,
            ),
            Gap(30),
            ListenableBuilder(
              listenable: emailOrPhoneController,
              builder: (context, _) {
                return AppPrimaryButton(
                  isDisabled:
                      validateEmail(emailOrPhoneController.text) != null &&
                      validateNigerianPhoneNumber(
                            emailOrPhoneController.text,
                          ) !=
                          null,
                  child: Text('Continue', style: AppText.buttonText),
                  onTap: () {
                    if (emailOrPhoneController.text.trim().isEmpty) return;
                    if (validateEmail(emailOrPhoneController.text) != null &&
                        validateNigerianPhoneNumber(
                              emailOrPhoneController.text,
                            ) !=
                            null) {
                      return;
                    }

                    context.pushNamed(
                      SelectPlanScreen.name,
                      queryParameters: {'email': emailOrPhoneController.text},
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
