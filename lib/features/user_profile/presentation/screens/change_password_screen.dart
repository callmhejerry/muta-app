import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/core/widgets/app_text_field.dart';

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
              obsureText: true,
              hintText: "Enter your current password",
              prefixIcon: SvgPicture.asset(
                'assets/svgs/padlock.svg',
                fit: BoxFit.scaleDown,
              ),
            ),
            Gap(20),
            AppTextField(
              controller: newPasswordController,
              title: Text('New password'),
              obsureText: true,
              hintText: "Enter your new password",
              prefixIcon: SvgPicture.asset(
                'assets/svgs/padlock.svg',
                fit: BoxFit.scaleDown,
              ),
            ),
            Gap(20),
            AppTextField(
              controller: confirmPasswordController,
              title: Text('Confirm new password'),
              hintText: "Enter new password again",
              obsureText: true,
              prefixIcon: SvgPicture.asset(
                'assets/svgs/padlock.svg',
                fit: BoxFit.scaleDown,
              ),
            ),
            Gap(30),

            AppPrimaryButton(
              child: Text('Confirm', style: AppText.buttonText),
              onTap: () {},
            ),
            Gap(20),
          ],
        ),
      ),
    );
  }
}
