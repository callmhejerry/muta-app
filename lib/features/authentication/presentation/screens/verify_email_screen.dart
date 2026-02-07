import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/features/authentication/blocs/verification_bloc/verification_bloc.dart';
import 'package:muta_app/features/authentication/blocs/verification_bloc/verification_state.dart';
import 'package:muta_app/features/authentication/presentation/screens/login_screen.dart';
import 'package:pinput/pinput.dart';

class VerifyEmailScreen extends StatefulWidget {
  static const name = 'verify-email';
  static const path = '/auth/verify-email';
  const VerifyEmailScreen({
    super.key,
    required this.email,
    required this.phoneNumber,
  });

  final String email;
  final String phoneNumber;

  @override
  State<VerifyEmailScreen> createState() => _VerifyEmailScreenState();
}

class _VerifyEmailScreenState extends State<VerifyEmailScreen> {
  Timer? _resenOtpTimer;
  final ValueNotifier<int> _start = ValueNotifier(30);
  bool _isResendOtp = false;
  String? _otp;
  String? _phoneNumberOtp;

  VerificationBloc get verificationBloc => context.read<VerificationBloc>();

  @override
  void initState() {
    super.initState();
    _resenOtpTimer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (_start.value == 0) {
        _resenOtpTimer?.cancel();
        if (mounted) {
          setState(() {
            _isResendOtp = true;
          });
        }
        _start.value = 30;
      } else {
        _start.value = _start.value - 1;
      }
    });
  }

  void startTimer() {
    _resenOtpTimer?.cancel();
    _start.value = 30;
    _isResendOtp = false;
    _resenOtpTimer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (_start.value == 0) {
        _resenOtpTimer?.cancel();
        if (mounted) {
          setState(() {
            _isResendOtp = true;
          });
        }
        _start.value = 30;
      } else {
        _start.value = _start.value - 1;
      }
    });
    setState(() {});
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
                    Text('Verify your account', style: AppText.bodyLarge),
                    Gap(12),
                    Wrap(
                      alignment: WrapAlignment.center,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          'Please enter the six digit code sent to your email and phone number',
                          textAlign: TextAlign.center,
                          style: AppText.smallText,
                        ),

                        SizedBox(width: 7),
                        InkWell(
                          onTap: () {
                            context.pop();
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
                    Gap(30),
                    Column(
                      crossAxisAlignment: .start,
                      spacing: 8,
                      children: [
                        Text("Email"),
                        Pinput(
                          length: 6,
                          mainAxisAlignment: MainAxisAlignment.center,
                          onCompleted: (value) {
                            _otp = value;
                          },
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
                      ],
                    ),
                    Gap(30),
                    Column(
                      crossAxisAlignment: .start,
                      spacing: 8,
                      children: [
                        Text("Phone number"),
                        Pinput(
                          length: 6,
                          mainAxisAlignment: MainAxisAlignment.center,
                          onCompleted: (value) {
                            _phoneNumberOtp = value;
                          },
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
                      ],
                    ),
                    Gap(60),
                    BlocBuilder<VerificationBloc, VerificationState>(
                      builder: (context, state) {
                        return AppPrimaryButton(
                          showLoading: state.status == StateStatus.loading,
                          onTap: () {
                            if (_otp != null && _phoneNumberOtp != null) {
                              verificationBloc.verifyEmail(
                                email: widget.email,
                                phoneNumber: widget.phoneNumber,
                                otp: _otp!,
                                phoneNumberOtp: _phoneNumberOtp!,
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
                                                Text(switch (AppConfig
                                                    .userType) {
                                                  UserType.user =>
                                                    'It’s time to get in shape! 🎉',
                                                  UserType.coach =>
                                                    'All set coach! 🎉',
                                                }, style: AppText.bodyLarge),
                                                Gap(12),
                                                Text(
                                                  'Congrats! Your account has been successfully\nverified. ',
                                                  textAlign: TextAlign.center,
                                                  style: AppText.smallText,
                                                ),
                                                Gap(39),
                                                Image.asset(
                                                  'assets/images/verify_account.png',
                                                  height: 162,
                                                  width: 216,
                                                ),
                                                Gap(20),
                                                AppPrimaryButton(
                                                  child: Text(
                                                    'Proceed',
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
                            }
                          },
                          child: Text(
                            "Verify account",
                            style: AppText.buttonText,
                          ),
                        );
                      },
                    ),
                    Gap(60),
                    if (_isResendOtp)
                      TextButton(
                        onPressed: () {
                          startTimer();
                          verificationBloc.resendVerificationEmail(
                            email: widget.email,
                            phoneNumber: widget.phoneNumber,
                          );
                        },
                        child: Text(
                          'Resend code',
                          style: AppText.bodyBase.copyWith(
                            color: AppColors.primaryColor,
                          ),
                        ),
                      ),
                    if (!_isResendOtp)
                      ValueListenableBuilder(
                        valueListenable: _start,
                        builder: (context, value, child) {
                          return Text(
                            'Resend code in $value seconds',
                            style: AppText.bodyBase.copyWith(
                              color: AppColors.primaryColor,
                            ),
                          );
                        },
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
