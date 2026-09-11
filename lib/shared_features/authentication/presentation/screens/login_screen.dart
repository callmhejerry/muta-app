import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_text_field.dart';
import 'package:muta_app/core/widgets/apple_button.dart';
import 'package:muta_app/core/widgets/google_button.dart';
import 'package:muta_app/shared_features/authentication/blocs/login_bloc/login_bloc.dart';
import 'package:muta_app/shared_features/authentication/blocs/login_bloc/login_bloc_state.dart';
import 'package:muta_app/core/router/router.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late final TextEditingController emailController;
  late final TextEditingController passwordController;

  ValueNotifier<bool> rememberMe = ValueNotifier(true);

  LoginBloc get loginBloc => context.read<LoginBloc>();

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
    rememberMe.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<LoginBloc, LoginBlocState>(
        builder: (context, state) {
          return Stack(
            children: [
              SafeArea(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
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
                        hintText: "Enter your email",
                        prefixIcon: SvgPicture.asset(
                          'assets/svgs/mail.svg',
                          fit: BoxFit.scaleDown,
                        ),
                      ),
                      Gap(24),
                      AppTextField(
                        obsureText: obscureText,
                        controller: passwordController,
                        title: Text('Password'),
                        hintText: "Enter password",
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
                              ValueListenableBuilder(
                                valueListenable: rememberMe,
                                builder: (context, value, _) {
                                  return RadioGroup<bool>(
                                    onChanged: (value) {
                                      rememberMe.value = !rememberMe.value;
                                    },
                                    groupValue: true,
                                    child: Radio(
                                      visualDensity: VisualDensity.compact,
                                      value: value,
                                      materialTapTargetSize:
                                          MaterialTapTargetSize.shrinkWrap,
                                      activeColor: AppColors.brandBlack,
                                      toggleable: true,
                                    ),
                                  );
                                },
                              ),
                              Text('Remember', style: AppText.smallText),
                            ],
                          ),
                          InkWell(
                            onTap: () {
                              ForgotPasswordRoute().push(context);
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
                        onTap: () {
                          final email = emailController.text.trim();
                          final password = passwordController.text.trim();
                          if (email.isEmpty || password.isEmpty) {
                            showErrorMessage(
                              'Please fill in all fields',
                              error: '',
                              stackTrace: null,
                            );
                            return;
                          }
                          loginBloc.loginWithEmailAndPassword(
                            email: email,
                            password: password,
                          );
                        },
                        isDisabled: false,
                        showLoading:
                            state.status == StateStatus.loading &&
                            state.method == 'loginWithEmailAndPassword',
                        child: Text('Login', style: AppText.buttonText),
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
                        title: 'Login with Google',
                        onTap: () {
                          loginBloc.loginWithGoogle();
                        },
                      ),
                      Gap(10),
                      AppleButton(
                        title: 'Login with Apple',
                        onTap: () {
                          loginBloc.loginWithApple();
                        },
                      ),
                      Gap(30),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        spacing: 10,
                        children: [
                          Text("Don't have an account already?"),
                          InkWell(
                            onTap: () {
                              const SignUpRoute().replace(context);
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
                      Gap(5),
                      InkWell(
                        onTap: () {
                          switch (AppConfig.userType) {
                            case UserType.coach:
                              AppConfig.setUserType(UserType.user);
                            case UserType.user:
                              AppConfig.setUserType(UserType.coach);
                          }
                          const LoginRoute().pushReplacement(context);
                        },
                        child: Padding(
                          padding: .symmetric(vertical: 10.0),
                          child: Text(
                            switch (AppConfig.userType) {
                              .coach => 'Join as a User',
                              .user => "Join as a Coach",
                            },
                            style: AppText.buttonText.copyWith(
                              color: AppColors.primaryColor,
                              fontSize: 16,
                              fontWeight: .w500,
                            ),
                          ),
                        ),
                      ),
                      Gap(20),
                    ],
                  ),
                ),
              ),
              if (state.status == StateStatus.loading &&
                  state.method != 'loginWithEmailAndPassword')
                ModalBarrier(
                  color: Colors.black.withValues(alpha: 0.5),
                  dismissible: false,
                ),
              if (state.status == StateStatus.loading &&
                  state.method != 'loginWithEmailAndPassword')
                const Center(
                  child: SpinKitFadingCircle(
                    color: AppColors.primaryColor,
                    size: 24.0,
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
