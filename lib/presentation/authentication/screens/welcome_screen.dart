import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/presentation/authentication/screens/login_screen.dart';
import 'package:muta_app/presentation/authentication/screens/sign_up_screen.dart';

class WelcomeScreen extends StatelessWidget {
  static const name = 'welcome';
  static const path = '/auth/welcome';

  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Gap(23),
            Align(
              alignment: Alignment.centerRight,
              child: SvgPicture.asset('assets/svgs/overlay.svg'),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    Gap(93),
                    SvgPicture.asset('assets/logo/app_logo.svg'),
                    SvgPicture.asset('assets/logo/app_logo_long.svg'),
                    Gap(85),
                    Text('Ready to Get in Shape?', style: AppText.bodyLarge),
                    Gap(19),
                    Text(
                      'Create a profile and start tracking your progress today!',
                      textAlign: TextAlign.center,
                      style: AppText.bodyBase,
                    ),
                    Spacer(),
                    AppPrimaryButton(
                      onTap: () {
                        context.goNamed(SignUpScreen.name);
                      },
                      child: Text('Get Started', style: AppText.buttonText),
                    ),
                    Gap(23),
                    AppSecondaryButton(
                      onTap: () {
                        context.goNamed(LoginScreen.name);
                      },
                      child: Text('Log in', style: AppText.secButtonText),
                    ),
                    Gap(17),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
