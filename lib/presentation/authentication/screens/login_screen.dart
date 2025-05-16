import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_text_field.dart';
import 'package:muta_app/core/widgets/apple_button.dart';
import 'package:muta_app/core/widgets/google_button.dart';
import 'package:muta_app/presentation/authentication/screens/forgot_password_screen.dart';
import 'package:muta_app/presentation/authentication/screens/sign_up_screen.dart';

class LoginScreen extends StatefulWidget {
  static const name = 'login';
  static const path = '/auth/login';
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late final TextEditingController emailController;
  late final TextEditingController passwordController;

  bool obscureText = true;

  @override
  void initState() {
    super.initState();
    emailController = TextEditingController();
    passwordController = TextEditingController();
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20),
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Gap(23),
              SvgPicture.asset('assets/logo/app_logo.svg'),
              Gap(39),
              Text('Welcome back!', style: AppText.bodyLarge),
              Gap(12),
              Text(
                'Please enter your details to log in a new\naccount.',
                textAlign: TextAlign.center,
                style: AppText.smallText,
              ),
              Gap(32),

              AppTextField(
                controller: emailController,
                title: Text('Email'),
                hintText: "Enter your email address",
                prefixIcon: SvgPicture.asset(
                  'assets/svgs/mail.svg',
                  fit: BoxFit.scaleDown,
                ),
              ),
              Gap(24),
              AppTextField(
                controller: passwordController,
                title: Text('Password'),
                hintText: "Create a new password",
                prefixIcon: SvgPicture.asset(
                  'assets/svgs/lock.svg',
                  fit: BoxFit.scaleDown,
                ),
              ),
              Gap(10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    spacing: 1,
                    children: [
                      Radio(
                        visualDensity: VisualDensity.compact,
                        value: false,
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        activeColor: AppColors.brandBlack,
                        groupValue: true,
                        onChanged: (value) {},
                      ),
                      Text('Remember', style: AppText.smallText),
                    ],
                  ),
                  InkWell(
                    onTap: () {
                      context.pushNamed(ForgotPasswordScreen.name);
                    },
                    child: Text(
                      'Forgot password?',
                      style: AppText.smallText.copyWith(
                        color: AppColors.primaryColor,
                      ),
                    ),
                  ),
                ],
              ),
              Gap(30),
              AppPrimaryButton(
                onTap: () {},
                isDisabled: true,
                child: Text('Login', style: AppText.buttonText),
              ),
              Gap(30),
              Row(
                spacing: 12,
                children: [
                  Expanded(
                    child: Container(color: Color(0xffBABABA), height: 1),
                  ),
                  Text(
                    'OR',
                    style: AppText.smallText.copyWith(color: Color(0xff737373)),
                  ),
                  Expanded(
                    child: Container(color: Color(0xffBABABA), height: 1),
                  ),
                ],
              ),
              Gap(30),
              GoogleButton(title: 'Login with Google', onTap: () {}),
              Gap(10),
              AppleButton(title: 'Login with Apple', onTap: () {}),
              Gap(30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 10,
                children: [
                  Text("Don't have an account already?"),
                  InkWell(
                    onTap: () {
                      context.goNamed(SignUpScreen.name);
                    },
                    child: Text(
                      'Signup',
                      style: AppText.bodyBase.copyWith(
                        color: AppColors.primaryColor,
                      ),
                    ),
                  ),
                ],
              ),
              Gap(30),
            ],
          ),
        ),
      ),
    );
  }
}
