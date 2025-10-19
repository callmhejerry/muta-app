import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/core/widgets/app_text_field.dart';
import 'package:muta_app/features/user_profile/bloc/change_password_bloc/change_password_bloc.dart';
import 'package:muta_app/features/user_profile/bloc/change_password_bloc/change_password_state.dart';
import 'package:provider/provider.dart';

class ChangePasswordScreen extends StatefulWidget {
  static const name = 'change-password';
  static const path = 'change-password';
  static const coachName = 'coach-change-password';
  static const coachPath = 'coach/change-password';

  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  late final TextEditingController currentPasswordController;
  late final TextEditingController newPasswordController;
  late final TextEditingController confirmPasswordController;

  final ValueNotifier<bool> isNewPasswordObscure = ValueNotifier(true);
  final ValueNotifier<bool> isConfirmPasswordObscure = ValueNotifier(true);

  @override
  void initState() {
    super.initState();
    currentPasswordController = TextEditingController();
    newPasswordController = TextEditingController();
    confirmPasswordController = TextEditingController();
  }

  @override
  void dispose() {
    currentPasswordController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    isNewPasswordObscure.dispose();
    isConfirmPasswordObscure.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Change Password')),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          children: [
            AppTextField(
              controller: currentPasswordController,
              title: Text('Current password'),
              obsureText: false,
              hintText: "Enter your current password",
              prefixIcon: SvgPicture.asset(
                'assets/svgs/padlock.svg',
                fit: BoxFit.scaleDown,
              ),
            ),
            Gap(20),
            ValueListenableBuilder(
              valueListenable: isNewPasswordObscure,
              builder: (context, value, child) {
                return AppTextField(
                  controller: newPasswordController,
                  title: Text('New password'),
                  obsureText: value,
                  suffixIcon: IconButton(
                    icon: Icon(value ? Icons.visibility_off : Icons.visibility),
                    onPressed: () {
                      isConfirmPasswordObscure.value =
                          !isConfirmPasswordObscure.value;
                    },
                  ),
                  hintText: "Enter your new password",
                  prefixIcon: SvgPicture.asset(
                    'assets/svgs/padlock.svg',
                    fit: BoxFit.scaleDown,
                  ),
                );
              },
            ),
            Gap(20),
            ValueListenableBuilder(
              valueListenable: isConfirmPasswordObscure,
              builder: (context, value, child) {
                return AppTextField(
                  controller: confirmPasswordController,
                  title: Text('Confirm new password'),
                  hintText: "Enter new password again",
                  obsureText: value,
                  suffixIcon: IconButton(
                    icon: Icon(value ? Icons.visibility_off : Icons.visibility),
                    onPressed: () {
                      isConfirmPasswordObscure.value =
                          !isConfirmPasswordObscure.value;
                    },
                  ),
                  prefixIcon: SvgPicture.asset(
                    'assets/svgs/padlock.svg',
                    fit: BoxFit.scaleDown,
                  ),
                );
              },
            ),
            Gap(30),

            BlocConsumer<ChangePasswordBloc, ChangePasswordState>(
              listener: (context, state) {
                if (state.stateStatus == StateStatus.success) {
                  newPasswordController.clear();
                  confirmPasswordController.clear();
                  currentPasswordController.clear();
                }
              },
              builder: (context, state) {
                return AppPrimaryButton(
                  showLoading: state.stateStatus == StateStatus.loading,
                  child: Text('Confirm', style: AppText.buttonText),
                  onTap: () {
                    if (newPasswordController.text !=
                        confirmPasswordController.text) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("New passwords do not match")),
                      );
                      return;
                    }
                    final changePasswordBloc =
                        context.read<ChangePasswordBloc>();
                    changePasswordBloc.changePassword(
                      oldPassword: currentPasswordController.text.trim(),
                      newPassword: newPasswordController.text.trim(),
                    );
                  },
                );
              },
            ),
            Gap(20),
          ],
        ),
      ),
    );
  }
}
