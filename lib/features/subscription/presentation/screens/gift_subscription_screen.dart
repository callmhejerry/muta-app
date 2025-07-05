import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/core/widgets/app_text_field.dart';

class GiftSubscriptionScreen extends StatelessWidget {
  static const name = 'gift-subscription';
  static const path = 'gift-subcription';
  const GiftSubscriptionScreen({super.key});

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
        title: Text('Gift Subscription'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Gap(40),
            Align(
              child: Text(
                'Gift subscription for a MutaFit user',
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
            Text("Enter the user's email address", style: AppText.smallText),
            Gap(6),
            AppTextField(
              hintText: 'email@email.com',
              prefixIcon: SvgPicture.asset(
                'assets/svgs/mail.svg',
                fit: BoxFit.scaleDown,
              ),
            ),
            Gap(30),
            AppPremiumButton(
              child: Text('Continue', style: AppText.buttonText),
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}
