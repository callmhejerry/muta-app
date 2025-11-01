import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/form_validation_mixin.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/core/widgets/app_text_field.dart';
import 'package:muta_app/features/user_profile/bloc/verify_phone_number_bloc/verifiy_phone_number_state.dart';
import 'package:muta_app/features/user_profile/bloc/verify_phone_number_bloc/verify_phone_number_bloc.dart';
import 'package:pinput/pinput.dart';

class PhoneNumberVerificationScreen extends StatefulWidget {
  static const name = 'phone-number-verification-screen';
  static const path = 'phone-number-verification';

  static const coachPath = "coach/phone-number-verification";
  static const coachName = "coach-phone-number-verification-screen";
  const PhoneNumberVerificationScreen({super.key});

  @override
  State<PhoneNumberVerificationScreen> createState() =>
      _PhoneNumberVerificationScreenState();
}

class _PhoneNumberVerificationScreenState
    extends State<PhoneNumberVerificationScreen>
    with FormValidationMixin {
  late final VerifyPhoneNumberBloc verifyPhoneNumberBloc;
  late final TextEditingController phoneNumberController;

  String? _otp;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    phoneNumberController = TextEditingController();
    verifyPhoneNumberBloc = context.read<VerifyPhoneNumberBloc>();
  }

  @override
  void dispose() {
    phoneNumberController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Phone Number"), elevation: 1),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: BlocBuilder<VerifyPhoneNumberBloc, VerifiyPhoneNumberBlocState>(
          builder: (context, state) {
            return Form(
              key: formKey,
              child: Column(
                children: [
                  Gap(40),
                  Text(
                    "Adding a phone number will help us reach\nout to you easily when making deliveries",
                    textAlign: TextAlign.center,
                    style: AppText.smallText,
                  ),
                  Gap(44),
                  AppTextField(
                    controller: phoneNumberController,
                    hintText: "0700 000 0000",
                    validator: validateNigerianPhoneNumber,
                    keyboardType: TextInputType.phone,
                    prefixIcon: SvgPicture.asset(
                      'assets/svgs/call.svg',
                      fit: BoxFit.scaleDown,
                    ),
                  ),
                  Gap(30),
                  AppPrimaryButton(
                    showLoading:
                        state.sendVerificationCode == StateStatus.loading,
                    onTap: () {
                      formKey.currentState!.save();
                      if (formKey.currentState!.validate()) {
                        verifyPhoneNumberBloc.requestVerificationCode(
                          phoneNumber: phoneNumberController.text.trim(),
                        );
                      }
                    },
                    child: Text(
                      "Send Verification Code",
                      style: AppText.buttonText,
                    ),
                  ),

                  Gap(90),
                  Opacity(
                    opacity:
                        state.sendVerificationCode == StateStatus.success
                            ? 1
                            : 0.5,
                    child: AbsorbPointer(
                      absorbing:
                          !(state.sendVerificationCode == StateStatus.success),
                      child: Column(
                        children: [
                          Pinput(
                            length: 6,
                            enabled: true,
                            keyboardType: TextInputType.number,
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

                          Gap(30),
                          AppPrimaryButton(
                            showLoading:
                                state.verifyPhoneNumber == StateStatus.loading,
                            child: Text(
                              "Verify phone number",
                              style: AppText.buttonText,
                            ),
                            onTap: () {
                              if (_otp != null &&
                                  formKey.currentState!.validate()) {
                                verifyPhoneNumberBloc.verifyPhoneNumber(
                                  otp: _otp!,
                                  phoneNumber:
                                      phoneNumberController.text.trim(),
                                );
                              }
                            },
                          ),
                          Gap(100),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
