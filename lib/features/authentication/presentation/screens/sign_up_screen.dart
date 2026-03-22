import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/form_validation_mixin.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_text_field.dart';
import 'package:muta_app/core/widgets/apple_button.dart';
import 'package:muta_app/core/widgets/google_button.dart';
import 'package:muta_app/features/authentication/blocs/create_account_bloc/create_account_bloc.dart';
import 'package:muta_app/features/authentication/blocs/create_account_bloc/create_account_state.dart';
import 'package:muta_app/features/authentication/presentation/screens/login_screen.dart';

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
  late final TextEditingController phoneNumberController;
  final GlobalKey<FormState> _formKey = GlobalKey();

  final ValueNotifier<bool> isFormValidated = ValueNotifier(false);
  final ValueNotifier<bool> termsAccepted = ValueNotifier(false);

  bool obscureText = true;

  CreateAccountBloc get createAccountBloc => context.read<CreateAccountBloc>();

  @override
  void initState() {
    super.initState();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    phoneNumberController = TextEditingController();

    phoneNumberController.addListener(validateForm);
    emailController.addListener(validateForm);
    passwordController.addListener(validateForm);
  }

  void validateForm() {
    final isEmailValid = validateEmail(emailController.text) == null;
    final isPasswordValid = validatePassword(passwordController.text) == null;
    final isPhoneNumberValid =
        validateNigerianPhoneNumber(phoneNumberController.text) == null;

    final isTermsAccepted = termsAccepted.value;
    isFormValidated.value =
        isEmailValid &&
        isPasswordValid &&
        isTermsAccepted &&
        isPhoneNumberValid;
  }

  @override
  void dispose() {
    emailController.removeListener(validateForm);
    passwordController.removeListener(validateForm);
    phoneNumberController.removeListener(validateForm);

    emailController.dispose();
    passwordController.dispose();
    phoneNumberController.dispose();

    isFormValidated.dispose();
    termsAccepted.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CreateAccountBloc, CreateAccountState>(
      builder: (context, state) {
        return Scaffold(
          body: Stack(
            children: [
              SafeArea(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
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
                        // AppTextField(
                        //   controller: phoneNumberController,
                        //   title: Text('Phone number'),
                        //   validator: validateNigerianPhoneNumber,
                        //   hintText: "Enter your phone number",
                        //   prefixIcon: SvgPicture.asset(
                        //     'assets/svgs/call.svg',
                        //     fit: BoxFit.scaleDown,
                        //   ),
                        // ),
                        // Gap(24),
                        AppTextField(
                          controller: passwordController,
                          title: Text('Password'),
                          suffixIcon: GestureDetector(
                            onTap: () {
                              setState(() {
                                obscureText = !obscureText;
                              });
                            },
                            child: obscureText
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
                            ValueListenableBuilder(
                              valueListenable: termsAccepted,
                              builder: (context, isAccepted, _) {
                                return RadioGroup(
                                  groupValue: true,
                                  onChanged: (value) {
                                    termsAccepted.value = !termsAccepted.value;
                                    validateForm();
                                  },
                                  child: Radio(
                                    visualDensity: VisualDensity.compact,
                                    value: isAccepted,
                                    materialTapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                    activeColor: AppColors.brandBlack,
                                    toggleable: true,
                                  ),
                                );
                              },
                            ),
                            Expanded(
                              child: FittedBox(
                                child: Text(
                                  'You’re agreeing to our Terms and Conditions',
                                  style: AppText.smallText,
                                ),
                              ),
                            ),
                            Gap(20),
                          ],
                        ),
                        Gap(30),
                        ValueListenableBuilder(
                          valueListenable: isFormValidated,
                          builder: (context, isValid, _) {
                            return AppPrimaryButton(
                              onTap: () {
                                if (isValid) {
                                  createAccountBloc
                                      .registerWithEmailAndPassword(
                                        email: emailController.text,
                                        password: passwordController.text,
                                        phoneNumber: phoneNumberController.text,
                                      );
                                } else {
                                  if (!termsAccepted.value) {
                                    showErrorMessage(
                                      'Please accept the terms and conditions',
                                      error: '',
                                      stackTrace: null,
                                    );
                                  } else {
                                    showErrorMessage(
                                      'Please fill in all fields correctly',
                                      error: '',
                                      stackTrace: null,
                                    );
                                  }
                                }
                              },
                              isDisabled: !isValid,
                              showLoading:
                                  state.status == StateStatus.loading &&
                                  state.method ==
                                      'registerWithEmailAndPassword',
                              child: Text(
                                'Create account',
                                style: AppText.buttonText,
                              ),
                            );
                          },
                        ),
                        Gap(30),
                        Row(
                          spacing: 12,
                          children: [
                            Expanded(
                              child: Container(
                                color: Color(0xffBABABA),
                                height: 1,
                              ),
                            ),
                            Text(
                              'OR',
                              style: AppText.smallText.copyWith(
                                color: Color(0xff737373),
                              ),
                            ),
                            Expanded(
                              child: Container(
                                color: Color(0xffBABABA),
                                height: 1,
                              ),
                            ),
                          ],
                        ),
                        Gap(30),
                        GoogleButton(
                          title: 'Sign up with Google',
                          onTap: () {
                            createAccountBloc.registerWithGoogle();
                          },
                        ),
                        Gap(10),
                        AppleButton(
                          title: 'Sign up with Apple',
                          onTap: () {
                            createAccountBloc.registerWithApple();
                          },
                        ),
                        Gap(30),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          spacing: 10,
                          children: [
                            Text('Have an account already?'),
                            InkWell(
                              onTap: () {
                                context.pushReplacementNamed(LoginScreen.name);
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
              if (state.status == StateStatus.loading &&
                  state.method != 'registerWithEmailAndPassword')
                ModalBarrier(
                  color: Colors.black.withValues(alpha: .5),
                  dismissible: false,
                  onDismiss: () {},
                ),
              if (state.status == StateStatus.loading &&
                  state.method != 'registerWithEmailAndPassword')
                Center(
                  child: SpinKitFadingCircle(
                    color: AppColors.primaryColor,
                    size: 30.0,
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
