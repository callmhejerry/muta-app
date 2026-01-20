import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/core/widgets/app_text_field.dart';
import 'package:muta_app/features/authentication/presentation/screens/verify_reset_password_screen.dart';

class ForgotPasswordScreen extends StatefulWidget {
  static const name = 'forgot-password';
  static const path = '/auth/forgot-password';

  const ForgotPasswordScreen({super.key, this.email = ''});

  final String email;

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  late final TextEditingController _emailController;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController(text: widget.email);
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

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
                    Text('Forgot Password', style: AppText.bodyLarge),
                    Gap(12),
                    Text(
                      'Please enter the email associated\nwith this account',
                      textAlign: TextAlign.center,
                      style: AppText.smallText,
                    ),
                    Gap(60),
                    AppTextField(
                      controller: _emailController,
                      hintText: 'Enter your email address',
                      title: Text(
                        "Email",
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                          height: 1.5,
                        ),
                      ),
                    ),
                    Gap(30),
                    AppPrimaryButton(
                      onTap: () {
                        if (_emailController.text.trim().isEmpty) {
                          return;
                        }
                        context.pushReplacementNamed(
                          VerifyResetPasswordScreen.name,
                          pathParameters: {'email': _emailController.text},
                        );
                      },
                      child: Text(
                        'Continue',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppColors.brandWhite,
                          fontSize: 18,
                        ),
                      ),
                    ),
                    Gap(70),
                    TextButton(
                      onPressed: () {
                        context.pop();
                      },
                      child: Text('Go back'),
                    ),
                  ],
                ),
              ),
              Gap(82),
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
