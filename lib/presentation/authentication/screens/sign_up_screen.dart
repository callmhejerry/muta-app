import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/utils/form_validation_mixin.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_text_field.dart';
import 'package:muta_app/core/widgets/apple_button.dart';
import 'package:muta_app/core/widgets/google_button.dart';
import 'package:muta_app/presentation/authentication/screens/login_screen.dart';

class SignUpScreen extends StatefulWidget {
  static const name = 'sign-up';
  static const path = '/auth/sign-up';
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> with FormValidationMixin {
  late final TextEditingController emailController;
  late final TextEditingController passwordController;
  final GlobalKey<FormState> _formKey = GlobalKey();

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
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Gap(23),
                SvgPicture.asset('assets/logo/app_logo.svg'),
                Gap(39),
                Text('Create an account', style: AppText.bodyLarge),
                Gap(12),
                Text(
                  'Please enter your details to create a new\naccount.',
                  textAlign: TextAlign.center,
                  style: AppText.smallText,
                ),
                Gap(32),

                AppTextField(
                  controller: emailController,
                  title: Text('Email'),
                  validator: validateEmail,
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
                  suffixIcon: GestureDetector(
                    onTap: () {
                      setState(() {
                        obscureText = !obscureText;
                      });
                    },
                    child:
                        obscureText
                            ? Icon(Icons.visibility_outlined, size: 20)
                            : Icon(Icons.visibility_off_outlined, size: 20),
                  ),
                  obsureText: obscureText,
                  validator: validatePassword,
                  hintText: "Create a new password",
                  prefixIcon: SvgPicture.asset(
                    'assets/svgs/lock.svg',
                    fit: BoxFit.scaleDown,
                  ),
                ),
                Gap(10),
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
                    Text(
                      'You’re agreeing to our Terms and Conditions',
                      style: AppText.smallText,
                    ),
                  ],
                ),
                Gap(30),
                AppPrimaryButton(
                  onTap: () {},
                  isDisabled: true,
                  child: Text('Create account', style: AppText.buttonText),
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
                      style: AppText.smallText.copyWith(
                        color: Color(0xff737373),
                      ),
                    ),
                    Expanded(
                      child: Container(color: Color(0xffBABABA), height: 1),
                    ),
                  ],
                ),
                Gap(30),
                GoogleButton(title: 'Sign up with Google', onTap: () {}),
                Gap(10),
                AppleButton(title: 'Sign up with Apple', onTap: () {}),
                Gap(30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 10,
                  children: [
                    Text('Have an account already?'),
                    InkWell(
                      onTap: () {
                        context.goNamed(LoginScreen.name);
                      },
                      child: Text(
                        'Login',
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
      ),
    );
  }
}
