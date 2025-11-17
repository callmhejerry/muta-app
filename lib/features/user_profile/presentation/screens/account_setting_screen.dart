import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/features/user_profile/model/repository/user_repository.dart';
import 'package:muta_app/features/user_profile/presentation/screens/phone_number_verification_screen.dart';
import 'package:muta_app/locator.dart';

import '../widget/logout_dialog.dart';

class AccountSettingScreen extends StatelessWidget {
  static const name = 'account-setting';
  static const path = 'account-setting';
  static const coachPath = 'coach/account-setting';
  static const coachName = 'coach-account-setting';
  const AccountSettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Account Settings')),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 25, vertical: 30),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Color(0xffEDEDED)),
          ),
          child: StreamBuilder(
            initialData: sl<UserRepository>().user,
            stream: sl<UserRepository>().userStream,
            builder: (context, asyncSnapshot) {
              final user = asyncSnapshot.data;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 35,
                children: [
                  Column(
                    spacing: 8,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Email Address',
                        style: AppText.smallText.copyWith(
                          color: Color(0xff737373),
                        ),
                      ),

                      Text(
                        user?.email ?? '',
                        style: AppText.bodyBase.copyWith(
                          color: Color(0xff262626),
                        ),
                      ),
                    ],
                  ),
                  Column(
                    spacing: 8,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Phone Number',
                        style: AppText.smallText.copyWith(
                          color: Color(0xff737373),
                        ),
                      ),
                      Row(
                        spacing: 20,
                        children: [
                          Expanded(
                            child: Text(
                              user?.phoneNumber ?? "None Added",
                              style: AppText.bodyBase.copyWith(
                                color: Color(0xff262626),
                              ),
                            ),
                          ),
                          IconButton(
                            onPressed: () {
                              if (AppConfig.userType == UserType.coach) {
                                context.pushNamed(
                                  PhoneNumberVerificationScreen.coachName,
                                );
                              } else {
                                context.pushNamed(
                                  PhoneNumberVerificationScreen.name,
                                );
                              }
                            },
                            icon: Icon(Icons.add, color: Color(0xff737373)),
                          ),
                        ],
                      ),
                    ],
                  ),

                  InkWell(
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (contex) {
                          return LogoutDialog();
                        },
                      );
                    },
                    child: Text(
                      "Delete account",
                      style: AppText.bodyBase.copyWith(color: AppColors.error),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
