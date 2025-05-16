import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/presentation/authentication/screens/forgot_password_screen.dart';
import 'package:muta_app/presentation/authentication/screens/reset_password_screen.dart';
import 'package:pinput/pinput.dart';

class VerifyResetPasswordScreen extends StatefulWidget {
  static const name = 'verify-reset-password';
  static const path = '/auth/verify-reset-password/:email';

  final String email;
  const VerifyResetPasswordScreen({
    super.key,
    this.email = 'example.gmail.com',
  });

  @override
  State<VerifyResetPasswordScreen> createState() =>
      _VerifyResetPasswordScreenState();
}

class _VerifyResetPasswordScreenState extends State<VerifyResetPasswordScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    Gap(53),
                    SvgPicture.asset('assets/logo/app_logo.svg'),
                    Gap(66),
                    Text('Verify password reset', style: AppText.bodyLarge),
                    Gap(12),
                    Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          'Please enter the four digit code sent to:',
                          textAlign: TextAlign.center,
                          style: AppText.smallText,
                        ),
                        Text(
                          widget.email,
                          style: AppText.smallText.copyWith(
                            color: Color(0xff4b5563),
                          ),
                        ),
                        SizedBox(width: 7),
                        InkWell(
                          onTap: () {
                            context.pushReplacementNamed(
                              ForgotPasswordScreen.name,
                              queryParameters: {'email': widget.email},
                            );
                          },
                          child: Text(
                            'Change',
                            style: TextStyle(
                              decoration: TextDecoration.underline,
                              color: AppColors.primaryColor,
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Gap(60),
                    Pinput(
                      length: 4,
                      mainAxisAlignment: MainAxisAlignment.center,
                      defaultPinTheme: PinTheme(
                        textStyle: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                        height: 48,
                        width: 48,
                        decoration: BoxDecoration(
                          color: Color(0xffF3F4F6),
                          border: Border.all(
                            color: Color(0xffE0E0E0),
                            width: 1.5,
                          ),
                        ),
                      ),
                    ),
                    Gap(60),
                    AppPrimaryButton(
                      child: Text("Verify", style: AppText.buttonText),
                      onTap: () {
                        context.pushNamed(ResetPasswordScreen.name);
                      },
                    ),
                    Gap(60),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        'Resend code',
                        style: AppText.bodyBase.copyWith(
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ),
                    Gap(60),
                  ],
                ),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: SvgPicture.asset('assets/svgs/overlay.svg'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
