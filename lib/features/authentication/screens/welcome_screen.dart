import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/features/authentication/screens/login_screen.dart';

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
                    Spacer(flex: 93),
                    SvgPicture.asset('assets/logo/app_logo.svg'),
                    SvgPicture.asset('assets/logo/app_logo_long.svg'),

                    Spacer(),
                    Text('Continue as', style: AppText.bodyLarge),
                    Spacer(flex: 35),
                    AppPrimaryButton(
                      onTap: () {
                        AppConfig.setUserType(UserType.user);
                        context.pushNamed(LoginScreen.name);
                      },
                      child: Text('User', style: AppText.buttonText),
                    ),
                    Spacer(flex: 9),
                    SizedBox(
                      width: 274 / 390 * MediaQuery.sizeOf(context).width,
                      child: Text(
                        'Get fit with personalized plans and expert guidance',
                        textAlign: TextAlign.center,
                        style: AppText.smallText,
                      ),
                    ),
                    Gap(23),
                    AppPrimaryButton(
                      onTap: () {
                        AppConfig.setUserType(UserType.coach);
                        context.pushNamed(LoginScreen.name);
                      },
                      child: Text('Coach', style: AppText.buttonText),
                    ),
                    Spacer(flex: 9),
                    SizedBox(
                      width: 274 / 390 * MediaQuery.sizeOf(context).width,
                      child: Text(
                        'Share your expertise, mentor clients, and help them achieve their fitness goals',
                        textAlign: TextAlign.center,
                        style: AppText.smallText,
                      ),
                    ),
                    Spacer(flex: 23),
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
