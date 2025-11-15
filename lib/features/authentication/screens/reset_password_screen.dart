import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/form_validation_mixin.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/core/widgets/app_text_field.dart';
import 'package:muta_app/features/authentication/blocs/reset_password_bloc/reset_password_bloc.dart';
import 'package:muta_app/features/authentication/blocs/reset_password_bloc/reset_password_bloc_state.dart';
import 'package:muta_app/features/authentication/screens/login_screen.dart';

class ResetPasswordScreen extends StatefulWidget {
  static const name = 'reset-password';
  static const path = '/auth/reset-password/:email';
  final String email;
  const ResetPasswordScreen({super.key, required this.email});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen>
    with FormValidationMixin {
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  final ValueNotifier<bool> _isPasswordVisible = ValueNotifier(false);
  final ValueNotifier<bool> _isConfirmPasswordVisible = ValueNotifier(false);

  ResetPasswordBloc get resetPasswordBloc => context.read<ResetPasswordBloc>();

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _isConfirmPasswordVisible.dispose();
    _isPasswordVisible.dispose();
    super.dispose();
  }

  String? validateConfirmPassword(String? confirmPassword) {
    if (confirmPassword == null || confirmPassword.isEmpty) {
      return 'Confirm password cannot be empty';
    }
    if (confirmPassword != _passwordController.text) {
      return "Password doesn't match";
    }

    return null;
  }

  bool isValid() {
    final ispasswordValid =
        validatePassword(_passwordController.text.trim()) == null;
    final isConfirmPasswordValid =
        validateConfirmPassword(_confirmPasswordController.text.trim()) == null;

    return isConfirmPasswordValid && ispasswordValid;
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
                    Gap(23),
                    SvgPicture.asset('assets/logo/app_logo.svg'),
                    Gap(39),
                    Text('Reset password', style: AppText.bodyLarge),
                    Gap(12),
                    Text(
                      "Create a new, strong password for your account. Ensure it's unique and secure.",
                      textAlign: TextAlign.center,
                      style: AppText.smallText,
                    ),
                    Gap(32),
                    ValueListenableBuilder(
                      valueListenable: _isPasswordVisible,
                      builder: (context, value, _) {
                        return AppTextField(
                          hintText: 'Enter new password',
                          obsureText: !value,
                          validator: validatePassword,
                          controller: _passwordController,
                          prefixIcon: SvgPicture.asset(
                            'assets/svgs/lock.svg',
                            fit: BoxFit.scaleDown,
                          ),
                          title: Text('New password', style: AppText.smallText),
                          suffixIcon: InkWell(
                            onTap: () {
                              _isPasswordVisible.value =
                                  !_isPasswordVisible.value;
                            },
                            child:
                                value
                                    ? Icon(Icons.visibility, size: 20)
                                    : Icon(Icons.visibility_off, size: 20),
                          ),
                        );
                      },
                    ),
                    Gap(20),
                    ValueListenableBuilder(
                      valueListenable: _isConfirmPasswordVisible,
                      builder: (context, value, _) {
                        return AppTextField(
                          hintText: 'Enter new password again',
                          obsureText: !value,
                          validator: validateConfirmPassword,
                          prefixIcon: SvgPicture.asset(
                            'assets/svgs/lock.svg',
                            fit: BoxFit.scaleDown,
                          ),
                          controller: _confirmPasswordController,
                          title: Text(
                            'Confirm new password',
                            style: AppText.smallText,
                          ),
                          suffixIcon: InkWell(
                            onTap: () {
                              _isConfirmPasswordVisible.value =
                                  !_isConfirmPasswordVisible.value;
                            },
                            child:
                                value
                                    ? Icon(Icons.visibility, size: 20)
                                    : Icon(Icons.visibility_off, size: 20),
                          ),
                        );
                      },
                    ),
                    Gap(30),
                    BlocBuilder<ResetPasswordBloc, ResetPasswordBlocState>(
                      builder: (context, state) {
                        return AppPrimaryButton(
                          showLoading: state.status == StateStatus.loading,
                          child: Text('Confirm', style: AppText.buttonText),
                          onTap: () {
                            if (isValid()) {
                              resetPasswordBloc.resetPassword(
                                email: widget.email,
                                newPassword: _passwordController.text.trim(),
                                onSuccess: () {
                                  showModalBottomSheet(
                                    context: context,
                                    isDismissible: false,
                                    useSafeArea: true,
                                    enableDrag: false,

                                    builder: (context) {
                                      return BottomSheet(
                                        onClosing: () {},
                                        enableDrag: false,
                                        builder: (context) {
                                          return Container(
                                            padding: EdgeInsets.symmetric(
                                              horizontal: 20,
                                            ),
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.only(
                                                topLeft: Radius.circular(45),
                                                topRight: Radius.circular(45),
                                              ),
                                            ),
                                            child: Column(
                                              children: [
                                                Gap(50),
                                                Text(
                                                  'Brand new padlock and key 🎉',
                                                  style: AppText.bodyLarge,
                                                ),
                                                Gap(12),
                                                Text(
                                                  'Congrats! Your new password has been\nsuccessfully set.',
                                                  textAlign: TextAlign.center,
                                                  style: AppText.smallText,
                                                ),
                                                Gap(39),
                                                Image.asset(
                                                  'assets/images/reset_password.png',
                                                  height: 162,
                                                  width: 216,
                                                ),
                                                Gap(20),
                                                AppPrimaryButton(
                                                  child: Text(
                                                    'Go to Login',
                                                    style: AppText.buttonText,
                                                  ),
                                                  onTap: () {
                                                    context.goNamed(
                                                      LoginScreen.name,
                                                    );
                                                  },
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                      );
                                    },
                                  );
                                },
                              );
                            } else {
                              showErrorMessage(
                                'Please validate all the fields', error: '', stackTrace: null,
                              );
                            }
                          },
                        );
                      },
                    ),
                    Gap(70),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        'Go back',
                        style: AppText.bodyBase.copyWith(
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ),
                    Gap(27),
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
