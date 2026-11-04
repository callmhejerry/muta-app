import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/form_validation_mixin.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/core/widgets/app_text_field.dart';

import '../routes/subscription_route.dart';

class GiftSubscriptionScreen extends StatefulWidget {
  final String? firstName;
  final String? emailAddress;
  final String? phoneNumber;

  const GiftSubscriptionScreen({
    super.key,
    required this.emailAddress,
    required this.firstName,
    required this.phoneNumber,
  });

  @override
  State<GiftSubscriptionScreen> createState() => _GiftSubscriptionScreenState();
}

class _GiftSubscriptionScreenState extends State<GiftSubscriptionScreen>
    with FormValidationMixin {
  late TextEditingController emailController;
  late TextEditingController phoneController;
  late TextEditingController firstNameController;
  late TextEditingController customMessageController;

  @override
  void initState() {
    super.initState();
    emailController = TextEditingController(text: widget.emailAddress);
    phoneController = TextEditingController(text: widget.phoneNumber);
    firstNameController = TextEditingController(text: widget.firstName);
    customMessageController = TextEditingController();
  }

  @override
  void dispose() {
    emailController.dispose();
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
        // actions: [
        //   TextButton(
        //     onPressed: () {
        //       const RedeemSubscriptionRoute(
        //         code: "code",
        //         gifter: "Gifted by",
        //       ).push(context);
        //     },
        //     child: Text("Redeem"),
        //   ),
        // ],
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
                "Recipient’s first name or nick name",
                style: AppText.smallText,
              ),
              controller: firstNameController,
              hintText: 'Enter email',
              prefixIcon: Icon(Icons.person_outline, size: 14),
            ),
            Gap(20),

            AppTextField(
              title: Text(
                "Recipient’s email address",
                style: AppText.smallText,
              ),
              controller: emailController,
              hintText: 'Enter email',
              prefixIcon: SvgPicture.asset(
                'assets/svgs/mail.svg',
                fit: BoxFit.scaleDown,
              ),
            ),
            Gap(20),
            AppTextField(
              title: Text("Recipient’s phone number", style: AppText.smallText),
              controller: phoneController,
              hintText: 'Enter phone number',
              prefixIcon: SvgPicture.asset(
                'assets/svgs/call.svg',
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
              listenable: Listenable.merge([emailController, phoneController]),
              builder: (context, _) {
                return AppPrimaryButton(
                  isDisabled:
                      validateEmail(emailController.text) != null &&
                      validateNigerianPhoneNumber(phoneController.text) != null,
                  child: Text('Continue', style: AppText.buttonText),
                  onTap: () {
                    if (emailController.text.trim().isEmpty) return;
                    if (validateEmail(emailController.text) != null &&
                        validateNigerianPhoneNumber(emailController.text) !=
                            null) {
                      return;
                    }

                    SelectPlanRoute(
                      email: emailController.text,
                      giftMessage: customMessageController.text,
                      isGift: true,
                      recipientName: firstNameController.text,
                      phoneNumber: phoneController.text,
                    ).push(context);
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
