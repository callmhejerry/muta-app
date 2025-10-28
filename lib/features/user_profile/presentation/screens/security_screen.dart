import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/features/user_profile/presentation/screens/change_password_screen.dart';

class SecurityScreen extends StatelessWidget {
  static const name = 'security-screen';
  static const path = 'security-screen';
  static const coachName = 'coach-security-screen';
  static const coachPath = 'coach/security-screen';
  const SecurityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Security")),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          children: [
            Gap(10),
            InkWell(
              onTap: () {
                if (AppConfig.userType == UserType.coach) {
                  context.pushNamed(ChangePasswordScreen.coachName);
                } else {
                  context.pushNamed(ChangePasswordScreen.name);
                }
              },
              child: Container(
                padding: EdgeInsets.only(
                  left: 25,
                  right: 25,
                  top: 30,
                  bottom: 50,
                ),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.withValues(alpha: .5)),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 8,
                  children: [
                    Text(
                      "Password",
                      style: AppText.smallText.copyWith(
                        color: AppColors.neutrals,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('••••••••••••'),
                        SvgPicture.asset('assets/svgs/pencil.svg'),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
