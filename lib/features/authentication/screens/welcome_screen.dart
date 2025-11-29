import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/features/authentication/screens/login_screen.dart';

class WelcomeScreen extends StatefulWidget {
  static const name = 'welcome';
  static const path = '/auth/welcome';

  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    precacheImage(AssetImage('assets/images/welcome.png'), context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset('assets/images/welcome.png', fit: BoxFit.cover),
          ),
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    offset: Offset(0, 4),
                    blurRadius: 4,
                    color: Colors.black.withValues(alpha: .3),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: ClipRRect(
              child: SizedBox(
                height: MediaQuery.heightOf(context),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 3, sigmaY: 2),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color(0xffD9D9D9).withValues(alpha: 0),
                          Color(0xff737373).withValues(alpha: .05),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                Gap(23),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: [
                        Spacer(flex: 93),
                        SvgPicture.asset('assets/logo/app_logo.svg'),
                        SvgPicture.asset('assets/logo/app_logo_white.svg'),
                        Spacer(),
                        Text(
                          'Continue as',
                          style: AppText.bodyLarge.copyWith(
                            color: AppColors.brandWhite,
                          ),
                        ),
                        Spacer(flex: 35),
                        AppPrimaryButton(
                          onTap: () {
                            AppConfig.setUserType(UserType.user);
                            context.pushNamed(LoginScreen.name);
                          },
                          child: Text('Mutan', style: AppText.buttonText),
                        ),
                        Spacer(flex: 9),
                        Text(
                          'Get fit with personalized plans and expert guidance',
                          textAlign: TextAlign.center,
                          style: AppText.bodyBase.copyWith(
                            color: AppColors.brandWhite,
                          ),
                        ),
                        Gap(23),
                        AppGrayButton(
                          onTap: () {
                            AppConfig.setUserType(UserType.coach);
                            context.pushNamed(LoginScreen.name);
                          },
                          child: Text('Coach', style: AppText.buttonText),
                        ),
                        Spacer(flex: 9),
                        Text(
                          'Share your expertise, mentor clients, and help them achieve their fitness goals',
                          textAlign: TextAlign.center,
                          style: AppText.bodyBase.copyWith(
                            color: AppColors.brandWhite,
                          ),
                        ),
                        Spacer(flex: 20),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
